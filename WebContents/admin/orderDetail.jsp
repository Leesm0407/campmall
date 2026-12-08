<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%@ include file="adminCheck.jsp" %>
<%
	// 관리자 주문 상세 : 받는 사람·주소·상품 목록 + 상태 변경
	request.setCharacterEncoding("utf-8");
	int purchaseId = 0;
	try {
		purchaseId = Integer.parseInt(request.getParameter("purchaseId"));
	} catch (NumberFormatException e) {}

	Connection conn = ConnectionProvider.getConnection();
	Purchase purchase = null;
	try {
		PurchaseDao dao = new PurchaseDao();
		purchase = dao.selectById(conn, purchaseId);
		if (purchase != null) {
			purchase.setItems(dao.selectItems(conn, purchaseId));
		}
	} catch (SQLException e) {
		e.printStackTrace();
	} finally {
		JdbcUtil.close(conn);
	}
	if (purchase == null) {
		request.setAttribute("msg", "찾는 주문이 없어요.");
		request.setAttribute("url", "orderList.jsp");
		pageContext.forward("/common/alert.jsp");
		return;
	}
%>
<c:set var="o" value="<%=purchase%>"/>
<c:set var="statuses" value="<%=Purchase.STATUSES%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>주문 상세 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261208b">
</head>
<body class="admin-body">
<%@ include file="sidebar.jsp" %>

<main class="admin-main">
	<div class="admin-top">
		<h1>주문 상세</h1>
		<div class="admin-user">
			<a href="orderList.jsp" class="btn">주문 목록</a>
		</div>
	</div>

	<div class="admin-content">
		<h2 class="admin-h2">주문 정보</h2>
		<table class="grid-table view-table">
			<tr>
				<th scope="row">주문 번호</th>
				<td class="strong">O-<fmt:formatNumber value="${o.purchaseId}" pattern="0000"/></td>
				<th scope="row">주문일</th>
				<td><fmt:formatDate value="${o.purchaseDate}" pattern="yyyy-MM-dd HH:mm"/></td>
			</tr>
			<tr>
				<th scope="row">주문자</th>
				<td><c:out value="${o.userName}"/> <span class="small-id">(${o.userId})</span></td>
				<th scope="row">상태</th>
				<td><span class="status" data-status="${o.status}">${o.status}</span></td>
			</tr>
		</table>

		<h2 class="admin-h2">주문 상품</h2>
		<div class="table-scroll">
		<table class="grid-table mid">
			<thead>
				<tr>
					<th scope="col">상품</th>
					<th scope="col">주문 당시 가격</th>
					<th scope="col">수량</th>
					<th scope="col">금액</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${o.items}">
				<tr>
					<td>
						<div class="item-cell">
							<c:choose>
								<c:when test="${not empty item.image}"><img src="../images/products/${item.image}" alt="" class="thumb" onerror="this.style.visibility='hidden'"></c:when>
								<c:otherwise><span class="thumb"></span></c:otherwise>
							</c:choose>
							<span class="strong"><c:out value="${item.name}"/></span>
						</div>
					</td>
					<td class="right nowrap"><fmt:formatNumber value="${item.price}" pattern="#,###"/>원</td>
					<td class="nowrap">${item.amount}개</td>
					<td class="right nowrap strong"><fmt:formatNumber value="${item.subtotal}" pattern="#,###"/>원</td>
				</tr>
				</c:forEach>
			</tbody>
		</table>
		</div>

		<h2 class="admin-h2">배송 정보</h2>
		<table class="grid-table view-table">
			<tr><th scope="row">받는 사람</th><td><c:out value="${o.receiver}"/></td></tr>
			<tr><th scope="row">전화번호</th><td><c:out value="${o.phone}"/></td></tr>
			<tr><th scope="row">주소</th><td><c:out value="${o.address}"/></td></tr>
			<tr><th scope="row">요청사항</th><td><c:out value="${empty o.memo ? '-' : o.memo}"/></td></tr>
		</table>

		<h2 class="admin-h2">결제 및 상태</h2>
		<table class="grid-table view-table">
			<tr><th scope="row">상품 합계</th><td><fmt:formatNumber value="${o.itemTotal}" pattern="#,###"/>원</td></tr>
			<tr><th scope="row">배송비</th><td>${o.deliveryFee == 0 ? '무료' : ''}<c:if test="${o.deliveryFee > 0}"><fmt:formatNumber value="${o.deliveryFee}" pattern="#,###"/>원</c:if></td></tr>
			<tr class="total"><th scope="row">결제 금액</th><td><fmt:formatNumber value="${o.total}" pattern="#,###"/>원</td></tr>
			<tr>
				<th scope="row">상태 변경</th>
				<td>
					<c:choose>
					<c:when test="${o.status == '취소'}"><span class="stock-warn">취소된 주문은 상태를 바꿀 수 없습니다.</span></c:when>
					<c:otherwise>
					<form action="orderUpdate.jsp" method="post" class="status-form" onsubmit="return this.status.value != '취소' || confirm('주문을 취소하고 재고를 되돌릴까요?');">
						<input type="hidden" name="purchaseId" value="${o.purchaseId}">
						<input type="hidden" name="from" value="detail">
						<select name="status" class="select" aria-label="상태 변경">
							<c:forEach var="s" items="${statuses}">
							<option ${o.status == s ? 'selected' : ''}>${s}</option>
							</c:forEach>
						</select>
						<button type="submit" class="btn btn-dark">상태 저장</button>
					</form>
					</c:otherwise>
					</c:choose>
				</td>
			</tr>
		</table>
	</div>
</main>
</body>
</html>
