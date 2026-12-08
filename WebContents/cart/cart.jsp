<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%
	// 장바구니 목록 - pro0928 CHAPTER10/putCart.jsp의 목록 부분 방식
	// 세션의 List<Cart>를 돌면서 상품 정보(이름·가격·재고)를 DB에서 다시 읽어 채운다
	request.setCharacterEncoding("utf-8");
	@SuppressWarnings("unchecked") List<Cart> cart = (List<Cart>) session.getAttribute("CART");
	if (cart == null) {
		cart = new ArrayList<Cart>();
	}
	int itemTotal = 0;
	boolean stockProblem = false;   // 재고보다 많이 담은 상품이 있으면 주문 버튼을 막는다
	Connection conn = ConnectionProvider.getConnection();
	try {
		ProductDao dao = new ProductDao();
		Iterator<Cart> it = cart.iterator();
		while (it.hasNext()) {
			Cart c = it.next();
			Product product = dao.selectById(conn, c.getProductId());
			if (product == null) {   // 관리자가 삭제한 상품은 장바구니에서도 뺀다
				it.remove();
				continue;
			}
			c.fill(product);
			itemTotal += c.getSubtotal();
			if (c.isOverStock()) stockProblem = true;
		}
	} catch (SQLException e) {
		e.printStackTrace();
	} finally {
		JdbcUtil.close(conn);
	}
	int deliveryFee = cart.isEmpty() ? 0 : Purchase.deliveryFeeOf(itemTotal);
	int total = itemTotal + deliveryFee;
	int needMore = Purchase.FREE_DELIVERY - itemTotal;   // 무료배송까지 남은 금액
%>
<c:set var="cart" value="<%=cart%>"/>
<c:set var="itemTotal" value="<%=itemTotal%>"/>
<c:set var="deliveryFee" value="<%=deliveryFee%>"/>
<c:set var="total" value="<%=total%>"/>
<c:set var="needMore" value="<%=needMore%>"/>
<c:set var="stockProblem" value="<%=stockProblem%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>장바구니 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261130b">
</head>
<body>
<%@ include file="../common/header.jsp" %>

<main class="site-main">
<div class="page">
	<div class="page-title">
		<h1>장바구니</h1>
		<ol class="steps" aria-label="주문 단계">
			<li class="on">01 장바구니</li>
			<li>02 주문서 작성</li>
			<li>03 결제</li>
			<li>04 주문 완료</li>
		</ol>
	</div>

	<c:choose>
	<c:when test="${empty cart}">
	<div class="empty-box">
		<p>장바구니에 담긴 상품이 없습니다.</p>
		<a href="../product/productList.jsp" class="btn">쇼핑 계속하기</a>
	</div>
	</c:when>
	<c:otherwise>
	<div class="table-scroll">
	<table class="cart-table">
		<thead>
			<tr>
				<th scope="col" class="col-info">상품 정보</th>
				<th scope="col" class="col-qty">수량</th>
				<th scope="col" class="col-sub">구매 금액</th>
				<th scope="col" class="col-del">삭제</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="item" items="${cart}">
			<tr>
				<td class="col-info">
					<div class="cart-product">
						<a href="../product/productDetail.jsp?productId=${item.productId}" class="product-photo ${empty item.image ? 'empty' : ''}">
							<c:if test="${not empty item.image}">
							<img src="../images/products/${item.image}" alt="" onerror="this.parentNode.classList.add('empty')">
							</c:if>
							<span class="no-photo"><img src="../images/icons/no-photo.svg" width="32" height="32" alt=""></span>
						</a>
						<div class="cart-info">
							<a href="../product/productDetail.jsp?productId=${item.productId}" class="cart-name"><c:out value="${item.name}"/></a>
							<span class="muted"><fmt:formatNumber value="${item.price}" pattern="#,###"/>원</span>
							<c:if test="${item.stock == 0}"><span class="warn-text">품절된 상품입니다. 삭제 후 주문해 주세요.</span></c:if>
							<c:if test="${item.stock > 0 && item.overStock}"><span class="warn-text">재고 ${item.stock}개 남음. 수량을 줄여 주세요.</span></c:if>
						</div>
					</div>
				</td>
				<td class="col-qty">
					<c:if test="${item.stock > 0}">
					<form action="cartUpdate.jsp" method="post">
						<input type="hidden" name="productId" value="${item.productId}">
						<select name="amount" class="select" aria-label="<c:out value="${item.name}"/> 수량" onchange="this.form.submit()">
							<c:forEach var="n" begin="1" end="${item.maxAmount}">
							<option value="${n}" ${n == item.amount ? 'selected' : ''}>${n}개</option>
							</c:forEach>
							<c:if test="${item.overStock}"><option value="${item.amount}" selected>${item.amount}개</option></c:if>
						</select>
						<noscript><button type="submit" class="btn btn-sm">변경</button></noscript>
					</form>
					</c:if>
				</td>
				<td class="col-sub"><fmt:formatNumber value="${item.subtotal}" pattern="#,###"/>원</td>
				<td class="col-del">
					<form action="cartDelete.jsp" method="post">
						<input type="hidden" name="productId" value="${item.productId}">
						<button type="submit" class="btn btn-sm" aria-label="<c:out value="${item.name}"/> 삭제">삭제</button>
					</form>
				</td>
			</tr>
			</c:forEach>
		</tbody>
	</table>
	</div>

	<div class="sum-bar" aria-label="결제 예정 금액">
		<div class="sum-item"><span class="label">상품 합계</span><span class="num" id="itemTotal"><fmt:formatNumber value="${itemTotal}" pattern="#,##0"/>원</span></div>
		<span class="sum-op" aria-hidden="true">+</span>
		<div class="sum-item"><span class="label">배송비</span><span class="num" id="deliveryFee">${deliveryFee == 0 ? '무료' : ''}<c:if test="${deliveryFee > 0}"><fmt:formatNumber value="${deliveryFee}" pattern="#,###"/>원</c:if></span></div>
		<span class="sum-op" aria-hidden="true">=</span>
		<div class="sum-item total"><span class="label">결제 예정 금액</span><span class="num" id="orderTotal"><fmt:formatNumber value="${total}" pattern="#,##0"/>원</span></div>
	</div>
	<c:choose>
		<c:when test="${needMore > 0}"><p class="free-note"><fmt:formatNumber value="${needMore}" pattern="#,###"/>원 더 담으면 무료배송</p></c:when>
		<c:otherwise><p class="free-note">무료배송 조건(5만원 이상) 충족</p></c:otherwise>
	</c:choose>
	<div class="btn-row">
		<a href="../product/productList.jsp" class="btn btn-lg">계속 쇼핑하기</a>
		<c:choose>
			<c:when test="${stockProblem}">
			<button type="button" class="btn btn-lg" disabled>재고 확인 필요</button>
			</c:when>
			<c:otherwise>
			<a href="../order/orderForm.jsp" class="btn btn-black btn-lg">${empty sessionScope.LOGIN ? '로그인하고 주문하기' : '주문하기'}</a>
			</c:otherwise>
		</c:choose>
	</div>
	</c:otherwise>
	</c:choose>
</div>
</main>

<%@ include file="../common/footer.jsp" %>
</body>
</html>
