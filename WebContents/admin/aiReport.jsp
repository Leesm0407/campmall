<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="my.ai.OllamaPurchase" %>
<%@ include file="adminCheck.jsp" %>
<%
	// AI 매출 분석 - 수업 예제 ollama/ollamapurchase.jsp 방식
	// 질문을 POST로 받아 OllamaPurchase(주문·상품 데이터 + 질문 → Gemma 3)로 답변을 받는다.
	request.setCharacterEncoding("UTF-8");
	String question = request.getParameter("question");
	String answer = "";
	String error = "";

	if ("POST".equals(request.getMethod()) && question != null && !question.trim().isEmpty()) {
		try {
			OllamaPurchase ollama = new OllamaPurchase();
			answer = ollama.ask(question);
		} catch (IllegalArgumentException e) {
			error = e.getMessage();
		} catch (java.sql.SQLException e) {
			application.log("AI 분석용 주문 데이터 조회 실패", e);
			error = "DB 조회에 실패했습니다. 서버 로그와 DB 설정을 확인하세요.";
		} catch (InterruptedException e) {
			Thread.currentThread().interrupt();
			error = "요청 처리가 중단되었습니다.";
		} catch (Exception e) {
			application.log("Ollama 호출 실패", e);
			error = "AI 답변을 받지 못했습니다. Ollama가 실행 중인지 확인하세요. (localhost:11435, gemma3:12b)";
		}
	}
%>
<c:set var="question" value="<%=question%>"/>
<c:set var="answer" value="<%=answer%>"/>
<c:set var="error" value="<%=error%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AI 매출 분석 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261129">
</head>
<body class="admin-body">
<%@ include file="sidebar.jsp" %>

<main class="admin-main">
	<div class="admin-top">
		<h1>AI 매출 분석</h1>
		<div class="admin-user">
			<span><b><c:out value="${sessionScope.NAME}"/></b>님</span>
			<a href="../logout.jsp">로그아웃</a>
		</div>
	</div>

	<div class="admin-content">
		<p class="admin-desc">주문·상품 데이터를 Gemma 3(Ollama)가 읽고 질문에 답합니다. 답변은 참고용이고, 정확한 숫자는 주문 관리 화면에서 확인하세요.</p>

		<form method="post" action="aiReport.jsp" class="ai-form"
			onsubmit="document.getElementById('send').disabled=true;
					document.getElementById('send').textContent='분석 중...';">
			<div class="ai-examples">
				<span class="ai-examples-label">질문 예시</span>
				<button type="button" class="btn btn-sm" data-q="이번 달 매출과 주문 건수를 요약해 줘.">이번 달 요약</button>
				<button type="button" class="btn btn-sm" data-q="가장 많이 팔린 상품 3개와 판매 금액을 알려 줘.">많이 팔린 상품</button>
				<button type="button" class="btn btn-sm" data-q="카테고리별 매출을 비교하고 부족한 카테고리를 알려 줘.">카테고리 비교</button>
				<button type="button" class="btn btn-sm" data-q="취소된 주문이 있는 상품과 재고가 부족한 상품을 정리해 줘.">취소·재고 점검</button>
				<button type="button" class="btn btn-sm" data-q="구매 금액이 가장 많은 회원과 주문 내역을 알려 줘.">우수 회원</button>
			</div>
			<textarea name="question" id="question" class="textarea" rows="4" maxlength="500" required
				placeholder="주문·매출 데이터에 대해 질문하세요."><c:out value="${question}"/></textarea>
			<div class="ai-submit">
				<span class="note">답변까지 30초 정도 걸릴 수 있습니다.</span>
				<button id="send" type="submit" class="btn btn-dark">분석하기</button>
			</div>
		</form>

		<c:if test="${not empty answer}">
		<h2 class="admin-h2">분석 결과</h2>
		<div class="ai-answer"><c:out value="${answer}"/></div>
		</c:if>
		<c:if test="${not empty error}">
		<p class="ai-error"><c:out value="${error}"/></p>
		</c:if>
	</div>
</main>
<script>
	// 질문 예시 버튼을 누르면 질문 칸에 넣는다
	var examples = document.querySelectorAll("[data-q]");
	for (var i = 0; i < examples.length; i++) {
		examples[i].addEventListener("click", function () {
			var q = document.getElementById("question");
			q.value = this.getAttribute("data-q");
			q.focus();
		});
	}
</script>
</body>
</html>
