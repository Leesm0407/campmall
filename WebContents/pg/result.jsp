<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- 결제 안내 화면 - 수업 pg 예제 result.jsp 방식. PaymentServlet이 message(+ 토스가 보낸 이유 detail)를 넘겨 준다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>결제 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261130b">
</head>
<body>
<%@ include file="../common/header.jsp" %>
<main class="site-main">
<div class="page">
	<div class="page-title">
		<h1>결제</h1>
	</div>
	<div class="empty-box">
		<p><c:out value="${message}"/></p>
		<c:if test="${not empty detail}"><p class="form-note"><c:out value="${detail}"/></p></c:if>
		<a href="../cart/cart.jsp" class="btn btn-black">장바구니로 가기</a>
	</div>
</div>
</main>
<%@ include file="../common/footer.jsp" %>
</body>
</html>
