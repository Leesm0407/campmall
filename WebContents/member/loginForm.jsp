<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
	// 이미 로그인했으면 메인으로
	if (session.getAttribute("LOGIN") != null) {
		response.sendRedirect("../main/main.jsp");
		return;
	}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>로그인 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261208b">
</head>
<body>
<%@ include file="../common/header.jsp" %>

<%-- 로그인 폼 - CHAPTER10/loginForm.jsp 방식 (userId, password를 login.jsp로) --%>
<main class="auth-wrap">
	<div class="auth-box">
		<h1>로그인</h1>
		<form name="form1" method="post" action="login.jsp" onsubmit="return checkLogin(this)">
			<input type="hidden" name="returnUrl" value="<c:out value="${param.returnUrl}"/>">
			<div class="auth-fields">
				<label for="idfield" class="sr-only">아이디</label>
				<input type="text" name="userId" id="idfield" class="input" placeholder="아이디" autocomplete="username">
				<label for="pwfield" class="sr-only">비밀번호</label>
				<input type="password" name="password" id="pwfield" class="input" placeholder="비밀번호" autocomplete="current-password">
			</div>
			<button type="submit" class="btn btn-black btn-block btn-submit">로그인</button>
		</form>
		<p class="auth-note">관리자 계정으로 로그인하면 관리자 화면으로 이동합니다.</p>
		<div class="auth-divider"></div>
		<p class="auth-foot">아직 회원이 아니신가요?</p>
		<a href="registerForm.jsp" class="btn btn-block btn-join">회원가입</a>
	</div>
</main>

<%@ include file="../common/footer.jsp" %>
<script type="text/javascript">
function checkLogin(frm) {
	if (frm.userId.value.trim() == "" || frm.password.value == "") {
		alert("아이디와 비밀번호를 입력해 주세요.");
		return false;
	}
	return true;
}
</script>
</body>
</html>
