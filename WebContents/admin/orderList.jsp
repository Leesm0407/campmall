<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%@ include file="adminCheck.jsp" %>
<%
	// 주문 관리 : 상태별 보기 + 상태 변경 (?status= 없으면 전체)
	request.setCharacterEncoding("utf-8");
	String status = request.getParameter("status");
	if (!Purchase.isStatus(status)) {
		status = null;
	}

	Connection conn = ConnectionProvider.getConnection();
	List<Purchase> list = null;
	Map<String, Integer> counts = new HashMap<String, Integer>();   // 상태별 건수 (버튼 옆 숫자)
	try {
		PurchaseDao dao = new PurchaseDao();
		list = dao.selectList(conn, status);
		for (String s : Purchase.STATUSES) {
			counts.put(s, dao.countByStatus(conn, s));
		}
	} catch (SQLException e) {
		e.printStackTrace();
	} finally {
		JdbcUtil.close(conn);
	}
%>
<c:set var="list" value="<%=list%>"/>
<c:set var="statuses" value="<%=Purchase.STATUSES%>"/>
<c:set var="status" value="<%=status%>"/>
<c:set var="counts" value="<%=counts%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>주문 관리 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261129">
</head>
<body class="admin-body">
<%@ include file="sidebar.jsp" %>

<main class="admin-main">
	<div class="admin-top">
		<h1>주문 관리</h1>
		<div class="admin-user">
			<span><b><c:out value="${sessionScope.NAME}"/></b>님</span>
			<a href="../logout.jsp">로그아웃</a>
		</div>
	</div>

	<div class="admin-content">
		<div class="admin-bar">
			<nav class="filter-tabs" aria-label="상태별 보기">
				<a href="orderList.jsp" class="${empty status ? 'active' : ''}">전체</a>
				<c:forEach var="s" items="${statuses}">
				<c:url var="filterUrl" value="orderList.jsp"><c:param name="status" value="${s}"/></c:url>
				<a href="${filterUrl}" class="${status == s ? 'active' : ''}">${s} ${counts[s]}</a>
				</c:forEach>
			</nav>
			<span class="note">취소로 바꾸면 재고 자동 복구 / 취소된 주문은 상태 변경 불가</span>
		</div>

		<c:choose>
		<c:when test="${empty list}">
		<div class="empty-box"><p>해당하는 주문이 없습니다.</p></div>
		</c:when>
		<c:otherwise>
		<div class="table-scroll">
		<table class="grid-table wide">
			<thead>
				<tr>
					<th scope="col">주문 번호</th>
					<th scope="col">주문일</th>
					<th scope="col">주문자</th>
					<th scope="col">상품</th>
					<th scope="col">결제 금액</th>
					<th scope="col">상태</th>
					<th scope="col">상태 변경</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="o" items="${list}">
				<tr>
					<td class="nowrap"><a href="orderDetail.jsp?purchaseId=${o.purchaseId}" class="strong">O-<fmt:formatNumber value="${o.purchaseId}" pattern="0000"/></a></td>
					<td class="nowrap muted"><fmt:formatDate value="${o.purchaseDate}" pattern="MM-dd HH:mm"/></td>
					<td class="nowrap"><c:out value="${o.userName}"/> <span class="small-id">${o.userId}</span></td>
					<td class="left"><c:out value="${o.firstName}"/><c:if test="${o.itemCount > 1}"> <span class="muted">외 ${o.itemCount - 1}건</span></c:if></td>
					<td class="right nowrap"><fmt:formatNumber value="${o.total}" pattern="#,###"/>원</td>
					<td><span class="status" data-status="${o.status}">${o.status}</span></td>
					<td class="nowrap">
						<c:choose>
						<c:when test="${o.status == '취소'}"><span class="muted">변경 불가</span></c:when>
						<c:otherwise>
						<form action="orderUpdate.jsp" method="post" class="status-form" onsubmit="return this.status.value != '취소' || confirm('주문을 취소하고 재고를 되돌릴까요?');">
							<input type="hidden" name="purchaseId" value="${o.purchaseId}">
							<input type="hidden" name="filter" value="${status}">
							<select name="status" class="select" aria-label="O-${o.purchaseId} 상태 변경">
								<c:forEach var="s" items="${statuses}">
								<option ${o.status == s ? 'selected' : ''}>${s}</option>
								</c:forEach>
							</select>
							<button type="submit" class="btn btn-dark">저장</button>
						</form>
						</c:otherwise>
						</c:choose>
					</td>
				</tr>
				</c:forEach>
			</tbody>
		</table>
		</div>
		</c:otherwise>
		</c:choose>
	</div>
</main>
</body>
</html>
