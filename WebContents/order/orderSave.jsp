<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*,pg.PayOrder,pg.PaymentServlet" %>
<%@ include file="../common/loginCheck.jsp" %>
<%
	// 결제 성공 후 주문 저장 - 토스 결제창이 successUrl(이 파일)로 paymentKey, orderId, amount를 붙여 보내 준다.
	// 1) 세션의 결제 대기 주문(PAY_ORDER)과 주문번호·금액이 같은지 확인 (주소창에서 금액을 바꿔도 통과 못 함)
	// 2) 트랜잭션 : 재고 줄이기 → 주문 저장 → 주문 상품 저장 (CHAPTER10/cartpurchase.jsp + purchase.jsp 방식)
	// 3) 같은 트랜잭션 안에서 토스 승인 API(confirm) 호출 → 승인되면 commit, 아니면 rollback
	//    승인 전에는 카드에서 돈이 빠져나가지 않으므로, 재고가 모자라 저장에 실패해도 결제는 되지 않는다.
	request.setCharacterEncoding("utf-8");
	String loginId = (String) session.getAttribute("LOGIN");
	String paymentKey = request.getParameter("paymentKey");
	String orderId = request.getParameter("orderId");
	String amount = request.getParameter("amount");

	String msg = null;
	String next = "../cart/cart.jsp";   // 실패했을 때 이동할 곳
	int purchaseId = 0;

	// 1) 결제 대기 주문 확인 (꺼내면서 바로 지워서 새로고침해도 두 번 저장되지 않게 한다)
	PayOrder pay = null;
	synchronized (session) {
		Object saved = session.getAttribute("PAY_ORDER");
		if (saved instanceof PayOrder && ((PayOrder) saved).getOrderId().equals(orderId)) {
			pay = (PayOrder) saved;
			session.removeAttribute("PAY_ORDER");
		}
	}
	if (pay == null) {
		msg = "이미 처리됐거나 만료된 결제예요. 주문 내역을 확인해 주세요.";
		next = "myOrder.jsp";
	} else if (!String.valueOf(pay.getAmount()).equals(amount)) {
		msg = "결제 금액이 주문 금액과 달라요. 다시 주문해 주세요.";
	} else if (paymentKey == null || paymentKey.trim().isEmpty() || paymentKey.length() > 200) {
		msg = "결제 정보가 올바르지 않아요. 다시 주문해 주세요.";
	}

	// 2) + 3) 트랜잭션 : 재고 줄이기 → 주문 저장 → 주문 상품 저장 → 결제 승인 → commit
	if (msg == null) {
		List<Cart> items = new ArrayList<Cart>(pay.getItems());
		// 여러 사람이 동시에 주문해도 서로 기다리다 멈추지 않게 상품 번호 순서로 처리한다
		items.sort((a, b) -> Integer.compare(a.getProductId(), b.getProductId()));
		Connection conn = ConnectionProvider.getConnection();
		try {
			conn.setAutoCommit(false);
			ProductDao dao = new ProductDao();
			PurchaseDao pDao = new PurchaseDao();
			List<PurchaseItem> saveItems = new ArrayList<PurchaseItem>();
			int itemTotal = 0;
			for (Cart c : items) {
				Product product = dao.selectById(conn, c.getProductId());
				if (product == null) {
					msg = "판매가 끝난 상품이 있어 결제를 진행하지 않았어요. 장바구니를 확인해 주세요.";
					break;
				}
				// 재고가 주문 수량 이상일 때만 줄인다. 0줄이 바뀌었으면 재고 부족 (결제하는 사이 다른 사람이 산 경우)
				if (dao.decreaseStock(conn, c.getProductId(), c.getAmount()) == 0) {
					// 상품 이름은 alert("...") 안에 들어가므로 따옴표·꺾쇠를 바꿔 둔다
					msg = product.getName().replace("\\", "").replace("\"", "'").replace("<", "(").replace(">", ")")
							+ " 재고가 부족해 결제를 진행하지 않았어요.";
					break;
				}
				itemTotal += product.getPrice() * c.getAmount();   // DB 가격으로 다시 계산
				saveItems.add(new PurchaseItem(0, c.getProductId(), c.getAmount(), product.getPrice()));
			}
			Purchase purchase = pay.getPurchase();
			if (msg == null && itemTotal + Purchase.deliveryFeeOf(itemTotal) != purchase.getTotal()) {
				msg = "결제하는 사이 상품 가격이 바뀌었어요. 다시 주문해 주세요.";
			}
			if (msg == null) {
				purchase.setPurchaseDate(new java.util.Date());
				purchaseId = pDao.insert(conn, purchase);
				for (PurchaseItem item : saveItems) {
					item.setPurchaseId(purchaseId);
					pDao.insertItem(conn, item);
				}
				// 저장까지 다 된 다음에 토스에 결제 승인 요청 → 승인돼야 commit
				String error = PaymentServlet.confirm(paymentKey, orderId, purchase.getTotal());
				if (error != null) msg = error;
			}
			if (msg == null) {
				conn.commit();
			} else {
				conn.rollback();   // 이미 줄인 재고와 저장한 주문도 모두 되돌린다
			}
		} catch (SQLException e) {
			e.printStackTrace();
			JdbcUtil.rollback(conn);
			msg = "주문을 저장하지 못해 결제를 진행하지 않았어요. 잠시 후 다시 시도해 주세요.";
		} finally {
			JdbcUtil.close(conn);
		}
	}

	// 4) 성공 : 장바구니·한 번용 값 지우고 주문 내역으로 (redirect라서 새로고침해도 다시 저장되지 않는다)
	if (msg == null) {
		session.removeAttribute("CART");
		session.removeAttribute("ORDER_TOKEN");
		response.sendRedirect("myOrder.jsp?ordered=" + purchaseId);
		return;
	}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>결제 | 모닥</title>
</head>
<body>
<script>
	alert("<%= msg %>");
	location.href = "<%= next %>";
</script>
</body>
</html>
