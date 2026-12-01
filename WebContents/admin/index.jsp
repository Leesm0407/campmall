<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%@ include file="adminCheck.jsp" %>
<%
	// 관리자 홈 : 오늘 주문 / 배송 대기 / 이번 달 매출 / 품절·품절 임박 + 최근 주문 + 재고 적은 상품
	Connection conn = ConnectionProvider.getConnection();
	List<Purchase> recentList = null;
	List<Product> lowList = null;
	int todayCount = 0;
	int waiting = 0;
	int monthSales = 0;
	int lowCount = 0;
	int productCount = 0;
	int userCount = 0;
	try {
		PurchaseDao dao = new PurchaseDao();
		recentList = dao.selectRecent(conn, 5);
		todayCount = dao.countToday(conn);
		waiting = dao.countWaiting(conn);
		monthSales = dao.sumThisMonth(conn);
		ProductDao productDao = new ProductDao();
		lowList = productDao.selectLowStock(conn, 5);
		lowCount = productDao.countLowStock(conn);
		productCount = productDao.selectCount(conn);
		UserDao userDao = new UserDao();
		userCount = userDao.selectCount(conn);
	} catch (SQLException e) {
		e.printStackTrace();
	} finally {
		JdbcUtil.close(conn);
	}
%>
<c:set var="recentList" value="<%=recentList%>"/>
<c:set var="lowList" value="<%=lowList%>"/>
<c:set var="todayCount" value="<%=todayCount%>"/>
<c:set var="waiting" value="<%=waiting%>"/>
<c:set var="monthSales" value="<%=monthSales%>"/>
<c:set var="lowCount" value="<%=lowCount%>"/>
<c:set var="productCount" value="<%=productCount%>"/>
<c:set var="userCount" value="<%=userCount%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>관리자 홈 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261130b">
</head>
<body class="admin-body">
<%@ include file="sidebar.jsp" %>

<main class="admin-main">
	<div class="admin-top">
		<h1>관리자 홈</h1>
		<div class="admin-user">
			<span><b><c:out value="${sessionScope.NAME}"/></b>님</span>
			<a href="../member/logout.jsp">로그아웃</a>
		</div>
	</div>

	<div class="admin-content">
		<h2 class="admin-h2">오늘 현황</h2>
		<div class="table-scroll">
			<table class="grid-table stat-table">
				<thead>
					<tr>
						<th scope="col">오늘 주문</th>
						<th scope="col">배송 대기</th>
						<th scope="col">이번 달 매출</th>
						<th scope="col">품절·품절 임박</th>
						<th scope="col">등록 상품</th>
						<th scope="col">회원</th>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td><a href="orderList.jsp" id="stat-today">${todayCount}<small>건</small></a></td>
						<td><a href="orderList.jsp" id="stat-waiting">${waiting}<small>건</small></a></td>
						<td id="stat-sales"><fmt:formatNumber value="${monthSales}" pattern="#,##0"/><small>원</small></td>
						<td><a href="productList.jsp" id="stat-low" class="warn">${lowCount}<small>개</small></a></td>
						<td>${productCount}<small>개</small></td>
						<td>${userCount}<small>명</small></td>
					</tr>
				</tbody>
			</table>
		</div>
		<p class="table-note">오늘 주문과 이번 달 매출은 취소 제외 / 배송 대기 = 주문 접수 + 배송 준비</p>

		<div class="admin-two">
			<section>
				<div class="admin-sub">
					<h2>최근 주문</h2>
					<a href="orderList.jsp">전체보기</a>
				</div>
				<c:choose>
				<c:when test="${empty recentList}">
				<div class="empty-box"><p>주문이 없습니다.</p></div>
				</c:when>
				<c:otherwise>
				<div class="table-scroll">
					<table class="grid-table mid">
						<thead>
							<tr>
								<th scope="col">주문 번호</th>
								<th scope="col">주문자</th>
								<th scope="col">상품</th>
								<th scope="col">결제 금액</th>
								<th scope="col">상태</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="o" items="${recentList}">
							<tr>
								<td class="nowrap"><a href="orderDetail.jsp?purchaseId=${o.purchaseId}" class="strong">O-<fmt:formatNumber value="${o.purchaseId}" pattern="0000"/></a></td>
								<td class="nowrap"><c:out value="${o.userName}"/> <span class="small-id">${o.userId}</span></td>
								<td class="left"><c:out value="${o.firstName}"/><c:if test="${o.itemCount > 1}"> <span class="muted">외 ${o.itemCount - 1}건</span></c:if></td>
								<td class="right nowrap"><fmt:formatNumber value="${o.total}" pattern="#,###"/>원</td>
								<td><span class="status" data-status="${o.status}">${o.status}</span></td>
							</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
				</c:otherwise>
				</c:choose>
			</section>
			<section>
				<div class="admin-sub">
					<h2>재고 적은 상품</h2>
					<a href="productList.jsp">전체보기</a>
				</div>
				<table class="grid-table">
					<thead>
						<tr>
							<th scope="col">상품</th>
							<th scope="col">재고</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="p" items="${lowList}">
						<tr>
							<td class="left"><a href="productForm.jsp?productId=${p.productId}"><c:out value="${p.name}"/></a></td>
							<td class="nowrap">
								<c:choose>
									<c:when test="${p.soldOut}"><span class="stock-warn">품절</span></c:when>
									<c:when test="${p.lowStock}"><span class="stock-warn">${p.stock}개 (품절 임박)</span></c:when>
									<c:otherwise>${p.stock}개</c:otherwise>
								</c:choose>
							</td>
						</tr>
						</c:forEach>
					</tbody>
				</table>
			</section>
		</div>
	</div>
</main>
</body>
</html>
