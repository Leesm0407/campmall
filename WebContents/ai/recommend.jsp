<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="java.sql.*,java.util.*,my.util.*,my.dao.*,my.model.*,my.ai.OllamaRecommend" %>
<%
	// AI 장비 추천 - 수업 예제 ollama/movieollama.jsp 방식
	// 질문을 POST로 받아 OllamaRecommend(상품 목록 + 질문 → Gemma 3)로 답변을 받고,
	// 답변 속 [상품번호]를 찾아 실제 상품 카드로 보여 준다. (DB에 없는 번호는 보여 주지 않음)
	request.setCharacterEncoding("UTF-8");
	String question = request.getParameter("question");
	String answer = "";
	String error = "";
	List<Product> picks = new ArrayList<Product>();

	if ("POST".equals(request.getMethod()) && question != null && !question.trim().isEmpty()) {
		try {
			answer = new OllamaRecommend().ask(question);
			List<Integer> ids = OllamaRecommend.findProductIds(answer);
			if (!ids.isEmpty()) {
				Connection conn = ConnectionProvider.getConnection();
				try {
					ProductDao dao = new ProductDao();
					for (int id : ids) {
						Product p = dao.selectById(conn, id);
						if (p != null) picks.add(p);
						if (picks.size() == 8) break;
					}
				} finally {
					JdbcUtil.close(conn);
				}
			}
		} catch (IllegalArgumentException e) {
			error = e.getMessage();
		} catch (InterruptedException e) {
			Thread.currentThread().interrupt();
			error = "요청 처리가 중단되었습니다.";
		} catch (Exception e) {
			application.log("AI 장비 추천 실패", e);
			error = "지금은 AI 추천을 이용할 수 없습니다. 잠시 후 다시 시도해 주세요.";
		}
	}
%>
<c:set var="question" value="<%=question%>"/>
<c:set var="answer" value="<%=answer%>"/>
<c:set var="error" value="<%=error%>"/>
<c:set var="picks" value="<%=picks%>"/>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>AI 장비 추천 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261130b">
</head>
<body>
<%@ include file="../common/header.jsp" %>

<main class="site-main">
<div class="page">
	<div class="page-title">
		<h1>AI 장비 추천</h1>
		<p class="page-meta">모닥 상품 중에서 색상, 용도, 인원, 예산에 맞게 골라 드립니다.</p>
	</div>

	<form method="post" action="recommend.jsp" class="ai-form"
		onsubmit="document.getElementById('send').disabled=true;
				document.getElementById('send').textContent='추천 받는 중...';">
		<div class="ai-examples">
			<span class="ai-examples-label">이렇게 물어보세요</span>
			<button type="button" class="btn btn-sm" data-q="회색 캠핑 가구를 추천해 줘.">회색 캠핑 가구</button>
			<button type="button" class="btn btn-sm" data-q="처음 가는 2인 오토캠핑인데 꼭 필요한 장비를 추천해 줘.">2인 오토캠핑 입문</button>
			<button type="button" class="btn btn-sm" data-q="예산 50만원으로 4인 가족 캠핑 장비를 맞추고 싶어.">4인 가족, 예산 50만원</button>
			<button type="button" class="btn btn-sm" data-q="혼자 가는 겨울 백패킹에 필요한 장비를 알려 줘.">겨울 백패킹 1인</button>
			<button type="button" class="btn btn-sm" data-q="텐트는 있는데 캠핑장에서 요리할 장비가 필요해.">캠핑 요리 장비</button>
		</div>
		<textarea name="question" id="question" class="textarea" rows="3" maxlength="300" required
			placeholder="색상, 인원, 계절, 예산, 캠핑 방식을 적으면 더 정확하게 추천합니다."><c:out value="${question}"/></textarea>
		<div class="ai-submit">
			<span class="note">답변까지 30초 정도 걸릴 수 있습니다.</span>
			<button id="send" type="submit" class="btn btn-black">추천 받기</button>
		</div>
	</form>

	<c:if test="${not empty answer}">
	<section class="order-section">
		<h2 class="sub-title">AI 추천 결과</h2>
		<div class="ai-answer"><c:out value="${answer}"/></div>
		<p class="form-note">AI가 만든 답변이라 실제와 다를 수 있습니다. 가격과 재고는 상품 화면에서 확인해 주세요.</p>
	</section>
	<c:if test="${not empty picks}">
	<section class="order-section">
		<h2 class="sub-title">추천 상품 <span class="count">${fn:length(picks)}개</span></h2>
		<div class="product-grid">
			<c:forEach var="p" items="${picks}">
			<%@ include file="../common/productCard.jsp" %>
			</c:forEach>
		</div>
	</section>
	</c:if>
	</c:if>
	<c:if test="${not empty error}">
	<p class="ai-error"><c:out value="${error}"/></p>
	</c:if>
</div>
</main>

<%@ include file="../common/footer.jsp" %>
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
