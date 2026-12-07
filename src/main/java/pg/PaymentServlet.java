package pg;

import com.google.gson.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.net.URI;
import java.net.http.*;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.*;

@WebServlet({"/pg/checkout", "/pg/success", "/pg/fail"})
public class PaymentServlet extends HttpServlet {
    private static final int PRICE = 5000;
    private final HttpClient client = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build();
    // 결제위젯 연동 키(test_gck_/test_gsk_) 또는 API 개별 연동 키(test_ck_/test_sk_) 중 한 세트를 넣으세요.
    private static final String CLIENT_KEY = "test_ck_c19DdUqT5ZYedN0UD1r8ewyMVBPxREu2VB";
    private static final String SECRET_KEY = "test_sk_c19DdUqIytiorfQt5D8iAAudV9sPabwXsV";

    private static class Order implements java.io.Serializable {
        final String id = UUID.randomUUID().toString();
        final int amount = PRICE;
        boolean paid;
        String paymentKey;
    }

    private static boolean keysValid() {
        boolean widgetKeys = CLIENT_KEY.startsWith("test_gck_") && SECRET_KEY.startsWith("test_gsk_");
        boolean apiKeys = CLIENT_KEY.startsWith("test_ck_") && SECRET_KEY.startsWith("test_sk_");
        return widgetKeys || apiKeys;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.setHeader("Cache-Control", "no-store");
        res.setHeader("Referrer-Policy", "no-referrer");
        String message;
        switch (req.getServletPath()) {
            case "/pg/checkout":
                if (!keysValid()) {
                    message = "PaymentServlet.java 상단의 CLIENT_KEY와 SECRET_KEY에 같은 세트의 테스트 키를 입력하세요.";
                    break;
                }
                Order order = new Order();
                req.getSession().setAttribute(order.id, order);
                req.setAttribute("orderId", order.id);
                req.setAttribute("amount", order.amount);
                req.setAttribute("clientKey", CLIENT_KEY);
                req.getRequestDispatcher("/pg/checkout.jsp").forward(req, res);
                return;
            case "/pg/fail":
                message = "결제 인증이 취소되었거나 실패했습니다.";
                break;
            default:
                message = confirm(req);
        }
        req.setAttribute("message", message);
        req.getRequestDispatcher("/pg/result.jsp").forward(req, res);
    }

    private String confirm(HttpServletRequest req) {
        String id = req.getParameter("orderId");
        String key = req.getParameter("paymentKey");
        HttpSession session = req.getSession(false);
        Object attr = (session == null || id == null) ? null : session.getAttribute(id);
        if (!(attr instanceof Order)
                || !String.valueOf(((Order) attr).amount).equals(req.getParameter("amount"))
                || key == null || key.isBlank() || key.length() > 200) {
            return "주문 정보 또는 금액이 일치하지 않습니다. 세션 만료 여부를 확인하세요.";
        }
        Order order = (Order) attr;
        synchronized (order) {
            if (order.paymentKey != null && !order.paymentKey.equals(key)) return "결제 식별자가 다릅니다.";
            if (!order.paid) {
                order.paymentKey = key;
                JsonObject body = new JsonObject();
                body.addProperty("paymentKey", key);
                body.addProperty("orderId", id);
                body.addProperty("amount", order.amount);
                String auth = Base64.getEncoder().encodeToString((SECRET_KEY + ":").getBytes(StandardCharsets.UTF_8));
                HttpRequest call = HttpRequest.newBuilder(URI.create("https://api.tosspayments.com/v1/payments/confirm"))
                        .timeout(Duration.ofSeconds(15))
                        .header("Authorization", "Basic " + auth)
                        .header("Content-Type", "application/json")
                        .header("Idempotency-Key", id)
                        .POST(HttpRequest.BodyPublishers.ofString(body.toString())).build();
                try {
                    HttpResponse<String> response = client.send(call, HttpResponse.BodyHandlers.ofString());
                    if (response.statusCode() >= 500) return "승인 결과를 확인 중입니다. 이 페이지를 새로 고치세요.";
                    if (response.statusCode() != 200) return "PG 승인 요청이 거절되었습니다. 테스트 상점 결제내역을 확인하세요.";
                    JsonObject p = JsonParser.parseString(response.body()).getAsJsonObject();
                    order.paid = body.get("orderId").equals(p.get("orderId"))
                            && body.get("paymentKey").equals(p.get("paymentKey"))
                            && body.get("amount").equals(p.get("totalAmount"))
                            && new JsonPrimitive("DONE").equals(p.get("status"));
                    if (!order.paid) return "승인 응답이 주문과 일치하지 않습니다. 테스트 상점에서 확인하세요.";
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    return "승인 확인이 중단되었습니다. 이 페이지를 새로 고치세요.";
                } catch (IOException | JsonParseException | IllegalStateException e) {
                    return "승인 결과를 확인할 수 없습니다. 이 페이지를 새로 고치세요.";
                }
            }
            return "테스트 결제 완료 · 5,000원 · 주문번호 " + order.id;
        }
    }
}