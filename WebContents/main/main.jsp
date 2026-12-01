<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%
	// 모닥 메인 : 인기 상품 4개 (판매 수량 기준, 취소 제외) - CHAPTER10/catalog.jsp 흐름
	request.setCharacterEncoding("utf-8");
	Connection conn = ConnectionProvider.getConnection();
	List<Product> list = null;
	try {
		ProductDao dao = new ProductDao();
		list = dao.selectPopular(conn, 4);
	} catch (SQLException e) {
		e.printStackTrace();
	} finally {
		JdbcUtil.close(conn);
	}
%>
<c:set var="list" value="<%=list%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>모닥 - 캠핑용품 쇼핑몰</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261130b">
</head>
<body class="page-white">
<%@ include file="../common/header.jsp" %>

<main class="site-main">
	<section class="hero">
		<div class="hero-inner">
			<h1>오늘 밤은 모닥에서</h1>
			<p>텐트부터 랜턴까지, 캠핑에 필요한 장비를 한곳에서</p>
			<a href="../product/productList.jsp" class="btn btn-white">전체 상품 보기</a>
			<a href="../ai/recommend.jsp" class="btn btn-ghost">AI 장비 추천 받기</a>
		</div>
	</section>

	<div class="benefit-bar">
		<span>5만원 이상 무료배송</span>
		<span>평일 오후 2시 이전 주문 당일 출고</span>
		<span>주문 접수 단계에서 바로 취소 가능</span>
	</div>

	<section class="section cat-section">
		<div class="section-inner cat-menu">
			<c:url var="u1" value="../product/productList.jsp"><c:param name="category" value="텐트·타프"/></c:url>
			<a href="${u1}" class="cat-item">
				<span class="cat-icon"><img src="../images/icons/cat-tent.svg" width="36" height="36" alt=""></span>
				<span class="cat-name">텐트·타프</span>
			</a>
			<c:url var="u2" value="../product/productList.jsp"><c:param name="category" value="침낭·매트"/></c:url>
			<a href="${u2}" class="cat-item">
				<span class="cat-icon"><img src="../images/icons/cat-mat.svg" width="36" height="36" alt=""></span>
				<span class="cat-name">침낭·매트</span>
			</a>
			<c:url var="u3" value="../product/productList.jsp"><c:param name="category" value="캠핑 가구"/></c:url>
			<a href="${u3}" class="cat-item">
				<span class="cat-icon"><img src="../images/icons/cat-chair.svg" width="36" height="36" alt=""></span>
				<span class="cat-name">캠핑 가구</span>
			</a>
			<c:url var="u4" value="../product/productList.jsp"><c:param name="category" value="버너·조리"/></c:url>
			<a href="${u4}" class="cat-item">
				<span class="cat-icon"><img src="../images/icons/cat-pot.svg" width="36" height="36" alt=""></span>
				<span class="cat-name">버너·조리</span>
			</a>
			<c:url var="u5" value="../product/productList.jsp"><c:param name="category" value="랜턴·조명"/></c:url>
			<a href="${u5}" class="cat-item">
				<span class="cat-icon"><img src="../images/icons/cat-lantern.svg" width="36" height="36" alt=""></span>
				<span class="cat-name">랜턴·조명</span>
			</a>
		</div>
	</section>

	<section class="section">
		<div class="section-inner">
			<div class="section-head">
				<h2 class="section-title">BEST</h2>
				<a href="../product/productList.jsp?sort=popular" class="more-link">더보기</a>
			</div>
			<div class="product-grid best-grid">
				<c:forEach var="p" items="${list}">
				<%@ include file="../common/productCard.jsp" %>
				</c:forEach>
			</div>
		</div>
	</section>

	<section class="section section-banner">
		<div class="section-inner promo">
			<div class="promo-text">
				<h2>가볍게 떠나는<br>백패킹</h2>
				<p>1.6kg 원터치 텐트부터 타프까지</p>
				<a href="${u1}" class="btn btn-white">텐트·타프 보기</a>
			</div>
			<div class="promo-photo"><img src="../images/products/tent-backpack.jpg" alt="들풀 원터치 백패킹 텐트 2인"></div>
		</div>
	</section>
</main>

<%@ include file="../common/footer.jsp" %>
</body>
</html>
