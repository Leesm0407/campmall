<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*,pg.PayOrder" %>
<%@ include file="../common/loginCheck.jsp" %>
<%
	// 주문서 확인 → 결제로 이동 - CHAPTER10/cartpurchase.jsp 방식
	// 입력값과 재고를 확인하고, 금액은 브라우저에서 보낸 값을 쓰지 않고 DB 가격으로 다시 계산한다.
	// 아직 DB에 저장하지 않고 세션 PAY_ORDER에 결제 대기 주문으로 넣은 뒤 결제 화면(/pg/checkout)으로 보낸다.
	// 실제 저장(재고 차감 + 주문 저장)은 결제가 끝난 뒤 orderSave.jsp가 한다.
	request.setCharacterEncoding("utf-8");
	String loginId = (String) session.getAttribute("LOGIN");
	if (!"POST".equals(request.getMethod())) {
		response.sendRedirect("../cart/cart.jsp");
		return;
	}
	String receiver = request.getParameter("receiver");
	String phone = request.getParameter("phone");
	String zipcode = request.getParameter("zipcode");               // 주소 검색으로 채운 우편번호
	String address = request.getParameter("address");               // 주소 검색으로 채운 도로명(지번) 주소
	String detailAddress = request.getParameter("detailAddress");   // 직접 입력한 상세 주소
	String memo = request.getParameter("memo");
	receiver = receiver == null ? "" : receiver.trim();
	phone = phone == null ? "" : phone.trim();
	zipcode = zipcode == null ? "" : zipcode.trim();
	address = address == null ? "" : address.trim();
	detailAddress = detailAddress == null ? "" : detailAddress.trim();
	memo = memo == null ? "" : memo.trim();

	String msg = null;
	String next = null;       // 실패했을 때 이동할 곳 (null이면 이전 화면)

	// 1) 입력값 확인 (주문서와 같은 규칙)
	if (receiver.isEmpty() || receiver.length() > 30) msg = "받는 사람을 입력해 주세요.";
	else if (!phone.matches("[0-9-]{9,13}")) msg = "전화번호를 숫자와 -로 입력해 주세요.";
	else if (!zipcode.matches("[0-9]{5}") || address.isEmpty()) msg = "주소 검색 버튼을 눌러 주소를 선택해 주세요.";
	else if (address.length() > 150 || detailAddress.length() > 40) msg = "주소가 너무 길어요. 다시 확인해 주세요.";
	else if (memo.length() > 200) msg = "요청사항은 200자 이내로 입력해 주세요.";
	// 우편번호 + 기본 주소 + 상세 주소를 purchase 테이블의 address 한 칸에 저장 (예: (06236) 서울 강남구 테헤란로 152 101호)
	address = "(" + zipcode + ") " + address + (detailAddress.isEmpty() ? "" : " " + detailAddress);

	// 2) 주문서에서 받은 한 번용 값 확인 (새로고침·두 번 누르기로 같은 주문이 두 번 들어오는 것 방지)
	List<Cart> items = new ArrayList<Cart>();
	if (msg == null) {
		synchronized (session) {
			String token = request.getParameter("token");
			Object saved = session.getAttribute("ORDER_TOKEN");
			@SuppressWarnings("unchecked") List<Cart> cart = (List<Cart>) session.getAttribute("CART");
			if (saved == null || !saved.equals(token)) {
				msg = "이미 처리된 주문이에요. 주문 내역을 확인해 주세요.";
				next = "myOrder.jsp";
			} else if (cart == null || cart.isEmpty()) {
				msg = "장바구니가 비어 있어요.";
				next = "../cart/cart.jsp";
			} else {
				items.addAll(cart);   // 한 번용 값은 결제가 끝나 주문이 저장될 때(orderSave.jsp) 지운다 → 결제를 취소하고 다시 결제해도 됨
			}
		}
	}

	// 3) DB 가격으로 금액 계산 + 재고 확인 (재고는 아직 줄이지 않는다)
	PayOrder pay = null;
	if (msg == null) {
		Connection conn = ConnectionProvider.getConnection();
		try {
			ProductDao dao = new ProductDao();
			int itemTotal = 0;
			for (Cart c : items) {
				Product product = dao.selectById(conn, c.getProductId());
				if (product == null) {
					msg = "판매가 끝난 상품이 장바구니에 있어요. 장바구니를 확인해 주세요.";
					break;
				}
				if (product.getStock() < c.getAmount()) {
					// 상품 이름은 alert("...") 안에 들어가므로 따옴표·꺾쇠를 바꿔 둔다
					msg = product.getName().replace("\\", "").replace("\"", "'").replace("<", "(").replace(">", ")")
							+ " 재고가 부족해요.";
					break;
				}
				c.fill(product);                                    // 결제창에 보여 줄 상품 이름
				itemTotal += product.getPrice() * c.getAmount();   // DB 가격으로 계산
			}
			if (msg == null) {
				int deliveryFee = Purchase.deliveryFeeOf(itemTotal);
				Purchase purchase = new Purchase(loginId, receiver, phone, address, memo.isEmpty() ? null : memo,
						deliveryFee, itemTotal + deliveryFee, "주문 접수", new java.util.Date());
				pay = new PayOrder(purchase, items);
			} else {
				next = "../cart/cart.jsp";
			}
		} catch (SQLException e) {
			e.printStackTrace();
			msg = "주문을 확인하지 못했어요. 잠시 후 다시 시도해 주세요.";
			next = "../cart/cart.jsp";
		} finally {
			JdbcUtil.close(conn);
		}
	}

	// 4) 결제 대기 주문을 세션에 넣고 결제 화면으로 (장바구니는 결제가 끝날 때까지 그대로 둔다)
	if (msg == null) {
		session.setAttribute("PAY_ORDER", pay);
		response.sendRedirect("../pg/checkout");
		return;
	}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>주문 | 모닥</title>
</head>
<body>
<script>
	alert("<%= msg %>");
<% if (next == null) { %>
	history.go(-1);
<% } else { %>
	location.href = "<%= next %>";
<% } %>
</script>
</body>
</html>
