<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%@ include file="adminCheck.jsp" %>
<%
	// 관리자 상품 목록 - CHAPTER10/list.jsp 방식 (표 + 수정·삭제 버튼 + 상품 등록)
	// ?category= 가 있으면 그 카테고리 상품만 (없거나 잘못된 값이면 전체)
	request.setCharacterEncoding("utf-8");
	String category = request.getParameter("category");
	if (!Product.isCategory(category)) {
		category = null;
	}
	Connection conn = ConnectionProvider.getConnection();
	List<Product> allList = null;
	try {
		ProductDao dao = new ProductDao();
		allList = dao.selectList(conn, null, "");
	} catch (SQLException e) {
		e.printStackTrace();
	} finally {
		JdbcUtil.close(conn);
	}
	if (allList == null) {
		allList = new ArrayList<Product>();
	}
	// 카테고리별 상품 수(탭 옆 숫자)를 세고, 고른 카테고리 상품만 list에 담는다
	Map<String, Integer> counts = new HashMap<String, Integer>();
	for (String c : Product.CATEGORIES) {
		counts.put(c, 0);
	}
	List<Product> list = new ArrayList<Product>();
	for (Product p : allList) {
		if (counts.containsKey(p.getCategory())) {
			counts.put(p.getCategory(), counts.get(p.getCategory()) + 1);
		}
		if (category == null || category.equals(p.getCategory())) {
			list.add(p);
		}
	}
%>
<c:set var="list" value="<%=list%>"/>
<c:set var="total" value="<%=allList.size()%>"/>
<c:set var="category" value="<%=category%>"/>
<c:set var="categories" value="<%=Product.CATEGORIES%>"/>
<c:set var="counts" value="<%=counts%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>상품 관리 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261208b">
</head>
<body class="admin-body">
<%@ include file="sidebar.jsp" %>

<main class="admin-main">
	<div class="admin-top">
		<h1>상품 관리</h1>
		<div class="admin-user">
			<a href="productForm.jsp" class="btn btn-dark">상품 등록</a>
			<span><b><c:out value="${sessionScope.NAME}"/></b>님</span>
			<a href="../member/logout.jsp">로그아웃</a>
		</div>
	</div>

	<div class="admin-content">
		<div class="admin-bar">
			<nav class="filter-tabs" aria-label="카테고리별 보기">
				<a href="productList.jsp" class="${empty category ? 'active' : ''}">전체 ${total}</a>
				<c:forEach var="cat" items="${categories}">
				<c:url var="catUrl" value="productList.jsp"><c:param name="category" value="${cat}"/></c:url>
				<a href="${catUrl}" class="${category == cat ? 'active' : ''}">${cat} ${counts[cat]}</a>
				</c:forEach>
			</nav>
		</div>
		<c:choose>
		<c:when test="${empty list}">
		<div class="empty-box"><p>이 카테고리에 등록된 상품이 없습니다.</p></div>
		</c:when>
		<c:otherwise>
		<div class="table-scroll">
		<table class="grid-table wide">
			<thead>
				<tr>
					<th scope="col">사진</th>
					<th scope="col">상품 이름</th>
					<th scope="col">카테고리</th>
					<th scope="col">가격</th>
					<th scope="col">재고</th>
					<th scope="col">판매</th>
					<th scope="col">관리</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="p" items="${list}">
				<tr>
					<td class="thumb-cell">
						<c:choose>
							<c:when test="${not empty p.image}"><img src="../images/products/${p.image}" alt="" class="thumb" onerror="this.style.visibility='hidden'"></c:when>
							<c:otherwise><span class="thumb"></span></c:otherwise>
						</c:choose>
					</td>
					<td class="left"><a href="../product/productDetail.jsp?productId=${p.productId}" class="strong"><c:out value="${p.name}"/></a></td>
					<td class="muted nowrap">${p.category}</td>
					<td class="right nowrap"><fmt:formatNumber value="${p.price}" pattern="#,###"/>원</td>
					<td class="nowrap">
						<c:choose>
							<c:when test="${p.soldOut}"><span class="stock-warn">품절</span></c:when>
							<c:when test="${p.lowStock}"><span class="stock-warn">${p.stock}개 (품절 임박)</span></c:when>
							<c:otherwise>${p.stock}개</c:otherwise>
						</c:choose>
					</td>
					<td class="nowrap">${p.sold}개</td>
					<td class="nowrap">
						<div class="action-cell">
							<a href="productForm.jsp?productId=${p.productId}" class="btn">수정</a>
							<form action="productDelete.jsp" method="post" data-name="<c:out value="${p.name}"/>" onsubmit="return confirm(this.getAttribute('data-name') + ' 상품을 삭제할까요?');">
								<input type="hidden" name="productId" value="${p.productId}">
								<button type="submit" class="btn btn-danger">삭제</button>
							</form>
						</div>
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
