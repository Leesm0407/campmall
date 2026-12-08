<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*" %>
<%@ include file="../common/loginCheck.jsp" %>
<%
	// 1:1 문의 (고객) - 수업 예제 shop-chat/customer.jsp 방식
	// 메시지 보내기와 새 메시지 확인은 js/chat-customer.js가 chat.jsp를 2초마다 불러서 한다.
	if ("admin".equals(session.getAttribute("LOGIN"))) {   // 관리자는 답변 화면으로
		response.sendRedirect("../admin/inquiry.jsp");
		return;
	}
	response.setHeader("Cache-Control", "no-store");
	String token;
	synchronized (session) {
		if (session.getAttribute("chatToken") == null) {
			session.setAttribute("chatToken", UUID.randomUUID().toString());
		}
		token = (String) session.getAttribute("chatToken");
	}

	// 상품 상세의 '이 상품 문의하기'로 왔으면 문의할 상품을 위에 보여 준다 (?productId=)
	Product product = null;
	int productId = 0;
	try {
		productId = Integer.parseInt(request.getParameter("productId"));
	} catch (NumberFormatException e) {}
	if (productId > 0) {
		Connection conn = ConnectionProvider.getConnection();
		try {
			ProductDao dao = new ProductDao();
			product = dao.selectById(conn, productId);
		} catch (SQLException e) {
			e.printStackTrace();
		} finally {
			JdbcUtil.close(conn);
		}
	}
%>
<c:set var="token" value="<%=token%>"/>
<c:set var="p" value="<%=product%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>1:1 문의 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261208b">
<script src="../js/chat-customer.js" defer></script>
</head>
<body data-token="${token}">
<%@ include file="../common/header.jsp" %>

<main class="site-main">
<div class="page">
	<div class="page-title">
		<h1>1:1 문의</h1>
		<p class="page-meta">평일 10:00 - 18:00에 순서대로 답변드립니다.</p>
	</div>

	<div class="chat-wrap">
		<c:if test="${not empty p}">
		<div class="chat-product">
			<c:if test="${not empty p.image}"><img src="../images/products/${p.image}" alt="" class="thumb" onerror="this.style.visibility='hidden'"></c:if>
			<div>
				<span class="muted">문의 상품</span>
				<a href="../product/productDetail.jsp?productId=${p.productId}" class="cart-name"><c:out value="${p.name}"/></a>
			</div>
		</div>
		</c:if>
		<div class="chat-box">
			<div id="messages" class="chat-log" role="log" aria-label="대화 내용"></div>
			<form id="send" class="chat-form">
				<input name="message" class="input" aria-label="문의 내용" maxlength="500" required autocomplete="off"
					placeholder="궁금한 점을 입력하세요" value="<c:if test="${not empty p}">[<c:out value="${p.name}"/>] </c:if>">
				<button class="btn btn-black">보내기</button>
			</form>
		</div>
		<p id="status" class="chat-status" role="status"></p>
		<p class="chat-note">주문 관련 문의는 주문 번호(O-0000)를 함께 적어 주세요.</p>
	</div>
</div>
</main>

<%@ include file="../common/footer.jsp" %>
</body>
</html>
