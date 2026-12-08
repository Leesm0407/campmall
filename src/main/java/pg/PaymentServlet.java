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

// 토스페이먼츠 결제 - 수업 pg 예제(PaymentServlet)를 모닥 주문에 연결
// 주문서(orderForm.jsp) → order.jsp가 세션 PAY_ORDER에 결제 대기 주문 저장 → /pg/checkout 결제 화면
// → 토스 결제창 → 성공: order/orderSave.jsp (주문 저장 + confirm 승인) / 실패·취소: /pg/fail
@WebServlet({"/pg/checkout", "/pg/fail"})
public class PaymentServlet extends HttpServlet {
    private static final HttpClient client = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).build();
    // 결제위젯 연동 키(test_gck_/test_gsk_) 또는 API 개별 연동 키(test_ck_/test_sk_) 중 한 세트를 넣으세요.
    private static final String CLIENT_KEY = "test_ck_c19DdUqT5ZYedN0UD1r8ewyMVBPxREu2VB";
    private static final String SECRET_KEY = "test_sk_c19DdUqIytiorfQt5D8iAAudV9sPabwXsV";

    private static boolean keysValid() {
        boolean widgetKeys = CLIENT_KEY.startsWith("test_gck_") && SECRET_KEY.startsWith("test_gsk_");
        boolean apiKeys = CLIENT_KEY.startsWith("test_ck_") && SECRET_KEY.startsWith("test_sk_");
        return widgetKeys || apiKeys;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        res.setHeader("Cache-Control", "no-store");
        res.setHeader("Referrer-Policy", "no-referrer");
        HttpSession session = req.getSession(false);
        PayOrder pay = session == null ? null : (PayOrder) session.getAttribute("PAY_ORDER");
        String message;
        if ("/pg/checkout".equals(req.getServletPath())) {
            // 결제 화면 : order.jsp가 만든 결제 대기 주문의 금액·주문번호를 결제창에 넘긴다
            if (!keysValid()) {
                message = "PaymentServlet.java 상단의 CLIENT_KEY와 SECRET_KEY에 같은 세트의 테스트 키를 입력하세요.";
            } else if (pay == null) {
                message = "결제할 주문이 없어요. 장바구니에서 다시 주문해 주세요.";
            } else {
                req.setAttribute("pay", pay);
                req.setAttribute("clientKey", CLIENT_KEY);
                req.getRequestDispatcher("/pg/checkout.jsp").forward(req, res);
                return;
            }
        } else {
            // /pg/fail : 결제창에서 취소했거나 결제가 실패함 → 주문은 저장되지 않았고 장바구니는 그대로
            if (session != null) session.removeAttribute("PAY_ORDER");
            message = "결제가 취소되었거나 실패했어요. 주문은 저장되지 않았고 장바구니는 그대로 남아 있어요.";
            req.setAttribute("detail", req.getParameter("message"));   // 토스가 보내 준 이유 (화면에서 c:out으로 출력)
        }
        req.setAttribute("message", message);
        req.getRequestDispatcher("/pg/result.jsp").forward(req, res);
    }

    // 결제 승인 (토스 confirm API) - order/orderSave.jsp가 재고를 줄이고 주문을 저장한 트랜잭션 안에서 부른다.
    // 승인(DONE)되면 null, 아니면 화면에 보여 줄 메시지를 돌려준다. 승인 전에는 카드에서 돈이 빠져나가지 않는다.
    public static String confirm(String paymentKey, String orderId, int amount) {
        if (!keysValid()) return "결제 키가 설정되지 않았어요.";
        JsonObject body = new JsonObject();
        body.addProperty("paymentKey", paymentKey);
        body.addProperty("orderId", orderId);
        body.addProperty("amount", amount);
        String auth = Base64.getEncoder().encodeToString((SECRET_KEY + ":").getBytes(StandardCharsets.UTF_8));
        HttpRequest call = HttpRequest.newBuilder(URI.create("https://api.tosspayments.com/v1/payments/confirm"))
                .timeout(Duration.ofSeconds(15))
                .header("Authorization", "Basic " + auth)
                .header("Content-Type", "application/json")
                .header("Idempotency-Key", orderId)
                .POST(HttpRequest.BodyPublishers.ofString(body.toString())).build();
        try {
            HttpResponse<String> response = client.send(call, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() != 200) return "결제 승인이 거절되었어요. 다시 시도해 주세요.";
            JsonObject p = JsonParser.parseString(response.body()).getAsJsonObject();
            boolean paid = body.get("orderId").equals(p.get("orderId"))
                    && body.get("paymentKey").equals(p.get("paymentKey"))
                    && body.get("amount").equals(p.get("totalAmount"))
                    && new JsonPrimitive("DONE").equals(p.get("status"));
            return paid ? null : "결제 승인 결과가 주문과 달라요. 다시 시도해 주세요.";
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return "결제 승인 확인이 중단되었어요. 다시 시도해 주세요.";
        } catch (IOException | JsonParseException | IllegalStateException e) {
            return "결제 승인 결과를 확인할 수 없어요. 잠시 후 다시 시도해 주세요.";
        }
    }
}
