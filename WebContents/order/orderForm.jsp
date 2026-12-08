<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%
	// 주문서 - CHAPTER10/register.jsp 같은 입력 폼 + putCart.jsp의 장바구니 목록
	// 로그인하지 않았으면 로그인 화면으로 보내고, 로그인 후에는 장바구니로 돌아오게 한다
	if (session.getAttribute("LOGIN") == null) {
		response.sendRedirect("../member/loginForm.jsp?returnUrl="
				+ java.net.URLEncoder.encode(request.getContextPath() + "/cart/cart.jsp", "UTF-8"));
		return;
	}
	request.setCharacterEncoding("utf-8");
	String loginId = (String) session.getAttribute("LOGIN");
	@SuppressWarnings("unchecked") List<Cart> cart = (List<Cart>) session.getAttribute("CART");
	if (cart == null) {
		cart = new ArrayList<Cart>();
	}

	String msg = null;
	User user = null;
	int itemTotal = 0;
	Connection conn = ConnectionProvider.getConnection();
	try {
		ProductDao dao = new ProductDao();
		Iterator<Cart> it = cart.iterator();
		while (it.hasNext()) {
			Cart c = it.next();
			Product product = dao.selectById(conn, c.getProductId());
			if (product == null) {
				it.remove();
				continue;
			}
			c.fill(product);
			itemTotal += c.getSubtotal();
			if (c.isOverStock()) msg = "재고가 부족한 상품이 있어요. 장바구니에서 수량을 확인해 주세요.";
		}
		UserDao userDao = new UserDao();
		user = userDao.selectById(conn, loginId);   // 받는 사람·전화번호 기본값
	} catch (SQLException e) {
		e.printStackTrace();
		msg = "주문서를 불러오지 못했어요. 잠시 후 다시 시도해 주세요.";
	} finally {
		JdbcUtil.close(conn);
	}
	if (cart.isEmpty()) {
		msg = "장바구니가 비어 있어요.";
	}
	if (msg != null) {   // 장바구니가 비었거나 재고가 모자라면 안내 후 장바구니로
		request.setAttribute("msg", msg);
		request.setAttribute("url", "../cart/cart.jsp");
		pageContext.forward("/common/alert.jsp");
		return;
	}
	// 새로고침·두 번 누르기로 같은 주문이 두 번 저장되지 않게 주문서마다 한 번만 쓸 수 있는 값을 만든다
	String token = UUID.randomUUID().toString();
	session.setAttribute("ORDER_TOKEN", token);
	int deliveryFee = Purchase.deliveryFeeOf(itemTotal);
%>
<c:set var="cart" value="<%=cart%>"/>
<c:set var="user" value="<%=user%>"/>
<c:set var="token" value="<%=token%>"/>
<c:set var="itemTotal" value="<%=itemTotal%>"/>
<c:set var="deliveryFee" value="<%=deliveryFee%>"/>
<c:set var="total" value="<%=itemTotal + deliveryFee%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>주문서 작성 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261208b">
</head>
<body>
<%@ include file="../common/header.jsp" %>

<main class="site-main">
<div class="page">
	<div class="page-title">
		<h1>주문서 작성</h1>
		<ol class="steps" aria-label="주문 단계">
			<li>01 장바구니</li>
			<li class="on">02 주문서 작성</li>
			<li>03 결제</li>
			<li>04 주문 완료</li>
		</ol>
	</div>

	<form class="order-wrap" name="orderForm" action="order.jsp" method="post" onsubmit="return checkOrder(this)">
		<input type="hidden" name="token" value="${token}">
		<section class="order-section">
			<h2 class="sub-title">주문 상품 <span class="count">${cart.size()}개</span></h2>
			<div class="table-scroll">
			<table class="cart-table order-items">
				<thead>
					<tr>
						<th scope="col" class="col-info">상품 정보</th>
						<th scope="col" class="col-qty">수량</th>
						<th scope="col" class="col-sub">구매 금액</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="item" items="${cart}">
					<tr>
						<td class="col-info">
							<div class="cart-product">
								<span class="product-photo ${empty item.image ? 'empty' : ''}">
									<c:if test="${not empty item.image}">
									<img src="../images/products/${item.image}" alt="" onerror="this.parentNode.classList.add('empty')">
									</c:if>
									<span class="no-photo"></span>
								</span>
								<span class="cart-name"><c:out value="${item.name}"/></span>
							</div>
						</td>
						<td class="col-qty">${item.amount}개</td>
						<td class="col-sub"><fmt:formatNumber value="${item.subtotal}" pattern="#,###"/>원</td>
					</tr>
					</c:forEach>
				</tbody>
			</table>
			</div>
		</section>

		<section class="order-section">
			<div class="sub-head">
				<h2 class="sub-title">배송 정보</h2>
				<span class="req-note"><span class="req">*</span> 필수 입력</span>
			</div>
			<table class="form-table">
				<tr>
					<th scope="row"><label for="receiver">받는 사람</label> <span class="req">*</span></th>
					<td><input type="text" id="receiver" name="receiver" class="input w-md" maxlength="30" value="<c:out value="${user.name}"/>" autocomplete="name"></td>
				</tr>
				<tr>
					<th scope="row"><label for="phone">전화번호</label> <span class="req">*</span></th>
					<td><input type="tel" id="phone" name="phone" class="input w-md" maxlength="13" placeholder="010-1234-5678" value="<c:out value="${user.phone}"/>" autocomplete="tel"></td>
				</tr>
				<tr>
					<th scope="row"><label for="zipcode">우편번호</label> <span class="req">*</span></th>
					<td>
						<div class="input-row">
							<input type="text" id="zipcode" name="zipcode" class="input w-sm" placeholder="우편번호" readonly>
							<button type="button" class="btn" onclick="searchPostcode()">주소 검색</button>
						</div>
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="address">기본 주소</label> <span class="req">*</span></th>
					<td><input type="text" id="address" name="address" class="input" maxlength="150" placeholder="주소 검색 버튼을 눌러 주세요" readonly onclick="searchPostcode()"></td>
				</tr>
				<tr>
					<th scope="row"><label for="detailAddress">상세 주소</label></th>
					<td><input type="text" id="detailAddress" name="detailAddress" class="input" maxlength="40" placeholder="동·호수 등 (선택)" autocomplete="address-line2"></td>
				</tr>
				<tr>
					<th scope="row"><label for="memo">요청사항</label> <span class="muted">(선택)</span></th>
					<td><input type="text" id="memo" name="memo" class="input" maxlength="200" placeholder="예) 문 앞에 놓아 주세요."></td>
				</tr>
			</table>
		</section>

		<section class="order-section">
			<h2 class="sub-title">결제 정보</h2>
			<table class="form-table">
				<tr><th scope="row">상품 합계</th><td><fmt:formatNumber value="${itemTotal}" pattern="#,###"/>원</td></tr>
				<tr><th scope="row">배송비</th><td>${deliveryFee == 0 ? '무료' : ''}<c:if test="${deliveryFee > 0}"><fmt:formatNumber value="${deliveryFee}" pattern="#,###"/>원</c:if></td></tr>
				<tr class="total"><th scope="row">최종 결제 금액</th><td><fmt:formatNumber value="${total}" pattern="#,###"/>원</td></tr>
			</table>
			<p class="form-note">다음 단계에서 토스페이먼츠 테스트 결제창으로 결제해요. 결제가 승인되면 주문이 저장돼요.</p>
		</section>

		<div class="btn-row">
			<a href="../cart/cart.jsp" class="btn btn-lg">장바구니로 돌아가기</a>
			<button type="submit" name="ok" class="btn btn-black btn-lg btn-wide"><fmt:formatNumber value="${total}" pattern="#,###"/>원 결제하기</button>
		</div>
	</form>
</div>
</main>

<%@ include file="../common/footer.jsp" %>
<!-- 카카오 우편번호 API - 수업 예제 CHAPTER10/zipcode/address.jsp 방식 -->
<script src="https://t1.kakaocdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script type="text/javascript">
function searchPostcode() {
	new kakao.Postcode({
		oncomplete: function(data) {
			// 우편번호
			document.getElementById("zipcode").value = data.zonecode;
			// 도로명 또는 지번 주소
			var address = data.userSelectedType === 'R' ? data.roadAddress : data.jibunAddress;
			document.getElementById("address").value = address;
			// 상세주소에 커서 이동
			document.getElementById("detailAddress").focus();
		}
	}).open();
}
function checkOrder(frm) {
	if (frm.receiver.value.trim() == "") {
		alert("받는 사람을 입력해 주세요.");
		frm.receiver.focus();
		return false;
	}
	if (!/^[0-9-]{9,13}$/.test(frm.phone.value.trim())) {
		alert("전화번호를 숫자와 -로 입력해 주세요. 예) 010-1234-5678");
		frm.phone.focus();
		return false;
	}
	if (frm.zipcode.value == "" || frm.address.value == "") {
		alert("주소 검색 버튼을 눌러 주소를 선택해 주세요.");
		searchPostcode();
		return false;
	}
	frm.ok.disabled = true;
	frm.ok.textContent = "결제 준비 중...";
	return true;
}
</script>
</body>
</html>
