<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.UUID" %>
<%@ include file="adminCheck.jsp" %>
<%
	// 1:1 문의 답변 (관리자) - 수업 예제 shop-chat/manager.jsp 방식
	// 매니저 비밀번호(PIN) 대신 관리자 로그인(adminCheck.jsp)으로 확인한다.
	// 문의 목록과 대화는 js/chat-manager.js가 ../chat.jsp를 2초마다 불러서 보여 준다.
	response.setHeader("Cache-Control", "no-store");
	String token;
	synchronized (session) {
		if (session.getAttribute("chatToken") == null) {
			session.setAttribute("chatToken", UUID.randomUUID().toString());
		}
		token = (String) session.getAttribute("chatToken");
	}
	String room = request.getParameter("room");   // 고르는 고객의 아이디
	if (room == null || !room.matches("[A-Za-z0-9_]{1,20}")) {
		room = "";
	}
%>
<c:set var="token" value="<%=token%>"/>
<c:set var="room" value="<%=room%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>1:1 문의 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261130">
</head>
<body class="admin-body" data-room="${room}" data-token="${token}">
<%@ include file="sidebar.jsp" %>

<main class="admin-main">
	<div class="admin-top">
		<h1>1:1 문의</h1>
		<div class="admin-user">
			<span><b><c:out value="${sessionScope.NAME}"/></b>님</span>
			<a href="../logout.jsp">로그아웃</a>
		</div>
	</div>

	<div class="admin-content">
		<p class="admin-desc">고객이 보낸 문의에 답변합니다. 대화는 서버 메모리에 저장되어 톰캣을 다시 시작하면 지워집니다.</p>
		<div class="inquiry-layout">
			<aside class="room-panel">
				<h2 class="room-title">문의 목록</h2>
				<nav id="rooms" class="room-list" aria-label="문의 목록"></nav>
			</aside>
			<section class="chat-box" aria-label="상담 대화">
				<c:choose>
					<c:when test="${empty room}">
					<p class="chat-placeholder">왼쪽 문의 목록에서 고객을 선택해 주세요.</p>
					</c:when>
					<c:otherwise>
					<div id="messages" class="chat-log" role="log" aria-label="대화 내용"></div>
					<form id="send" class="chat-form">
						<input name="message" class="input" aria-label="답변" maxlength="500" required autocomplete="off" placeholder="답변을 입력하세요">
						<button class="btn btn-dark">보내기</button>
					</form>
					</c:otherwise>
				</c:choose>
			</section>
		</div>
		<p id="status" class="chat-status" role="status"></p>
	</div>
</main>
<script src="../js/chat-manager.js"></script>
</body>
</html>
