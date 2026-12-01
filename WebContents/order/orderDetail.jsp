<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%@ include file="../common/loginCheck.jsp" %>
<%
	// 주문 상세 - CHAPTER10/detail.jsp 흐름 (?purchaseId=). 본인 주문만 볼 수 있다
	request.setCharacterEncoding("utf-8");
	String loginId = (String) session.getAttribute("LOGIN");
	int purchaseId = 0;
	try {
		purchaseId = Integer.parseInt(request.getParameter("purchaseId"));
	} catch (NumberFormatException e) {}

	Connection conn = ConnectionProvider.getConnection();
	Purchase purchase = null;
	try {
		PurchaseDao dao = new PurchaseDao();
		purchase = dao.selectById(conn, purchaseId);
		if (purchase != null && purchase.getUserId().equals(loginId)) {
			purchase.setItems(dao.selectItems(conn, purchaseId));
		}
	} catch (SQLException e) {
		e.printStackTrace();
	} finally {
		JdbcUtil.close(conn);
	}
	if (purchase == null || !purchase.getUserId().equals(loginId)) {
		request.setAttribute("msg", "본인 주문만 볼 수 있어요.");
		request.setAttribute("url", "myOrder.jsp");
		pageContext.forward("/common/alert.jsp");
		return;
	}
%>
<c:set var="o" value="<%=purchase%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>주문 상세 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261130b">
</head>
<body>
<%@ include file="../common/header.jsp" %>

<main class="site-main">
<div class="page">
	<div class="page-title">
		<h1>주문 O-<fmt:formatNumber value="${o.purchaseId}" pattern="0000"/> <span class="status" data-status="${o.status}">${o.status}</span></h1>
		<p class="page-meta"><fmt:formatDate value="${o.purchaseDate}" pattern="yyyy년 M월 d일 HH:mm"/> 주문</p>
	</div>

	<section class="order-section">
		<h2 class="sub-title">주문 상품</h2>
		<div class="table-scroll">
		<table class="cart-table order-items">
			<thead>
				<tr>
					<th scope="col" class="col-info">상품 정보</th>
					<th scope="col" class="col-sub">판매가</th>
					<th scope="col">수량</th>
					<th scope="col" class="col-sub">구매 금액</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${o.items}">
				<tr>
					<td class="col-info">
						<div class="cart-product">
							<c:choose>
								<c:when test="${not empty item.image}"><img src="../images/products/${item.image}" alt="" class="thumb" onerror="this.style.visibility='hidden'"></c:when>
								<c:otherwise><span class="thumb"></span></c:otherwise>
							</c:choose>
							<a href="../product/productDetail.jsp?productId=${item.productId}" class="cart-name"><c:out value="${item.name}"/></a>
						</div>
					</td>
					<td class="col-sub price-cell"><fmt:formatNumber value="${item.price}" pattern="#,###"/>원</td>
					<td>${item.amount}개</td>
					<td class="col-sub"><fmt:formatNumber value="${item.subtotal}" pattern="#,###"/>원</td>
				</tr>
				</c:forEach>
			</tbody>
		</table>
		</div>
	</section>

	<section class="order-section">
		<h2 class="sub-title">배송지 정보</h2>
		<table class="form-table">
			<tr><th scope="row">받는 사람</th><td><c:out value="${o.receiver}"/></td></tr>
			<tr><th scope="row">전화번호</th><td><c:out value="${o.phone}"/></td></tr>
			<tr><th scope="row">주소</th><td><c:out value="${o.address}"/></td></tr>
			<tr><th scope="row">요청사항</th><td><c:out value="${empty o.memo ? '-' : o.memo}"/></td></tr>
		</table>
	</section>

	<section class="order-section">
		<h2 class="sub-title">결제 정보</h2>
		<table class="form-table">
			<tr><th scope="row">상품 합계</th><td><fmt:formatNumber value="${o.itemTotal}" pattern="#,###"/>원</td></tr>
			<tr><th scope="row">배송비</th><td>${o.deliveryFee == 0 ? '무료' : ''}<c:if test="${o.deliveryFee > 0}"><fmt:formatNumber value="${o.deliveryFee}" pattern="#,###"/>원</c:if></td></tr>
			<tr class="total"><th scope="row">결제 금액</th><td><fmt:formatNumber value="${o.total}" pattern="#,###"/>원</td></tr>
		</table>
	</section>

	<div class="btn-row">
		<a href="myOrder.jsp" class="btn btn-lg">목록으로</a>
		<c:if test="${o.status == '주문 접수'}">
		<form action="cancel.jsp" method="post" onsubmit="return confirm('이 주문을 취소할까요?');">
			<input type="hidden" name="purchaseId" value="${o.purchaseId}">
			<button type="submit" class="btn btn-danger btn-lg">주문 취소</button>
		</form>
		</c:if>
	</div>
</div>
</main>

<%@ include file="../common/footer.jsp" %>
</body>
</html>
