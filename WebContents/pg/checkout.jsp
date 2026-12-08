<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- 결제 화면 - 수업 pg 예제 checkout.jsp 방식. PaymentServlet(/pg/checkout)이 pay(결제 대기 주문), clientKey를 넘겨 준다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>결제 | 모닥</title>
<link rel="icon" type="image/png" href="../images/logo-mark.png">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/pretendard@1.3.9/dist/web/static/pretendard-dynamic-subset.css">
<link rel="stylesheet" href="../css/style.css?v=20261208b">
</head>
<body>
<%@ include file="../common/header.jsp" %>
<main class="site-main">
<div class="page">
	<div class="page-title">
		<h1>결제</h1>
		<ol class="steps" aria-label="주문 단계">
			<li>01 장바구니</li>
			<li>02 주문서 작성</li>
			<li class="on">03 결제</li>
			<li>04 주문 완료</li>
		</ol>
	</div>

	<section class="order-section">
		<h2 class="sub-title">결제할 주문</h2>
		<table class="form-table">
			<tr><th scope="row">주문 상품</th><td><c:out value="${pay.orderName}"/></td></tr>
			<tr><th scope="row">받는 사람</th><td><c:out value="${pay.purchase.receiver}"/> (<c:out value="${pay.purchase.phone}"/>)</td></tr>
			<tr><th scope="row">배송지</th><td><c:out value="${pay.purchase.address}"/></td></tr>
			<tr><th scope="row">배송비</th><td>${pay.purchase.deliveryFee == 0 ? '무료' : ''}<c:if test="${pay.purchase.deliveryFee > 0}"><fmt:formatNumber value="${pay.purchase.deliveryFee}" pattern="#,###"/>원</c:if></td></tr>
			<tr class="total"><th scope="row">최종 결제 금액</th><td><fmt:formatNumber value="${pay.amount}" pattern="#,###"/>원</td></tr>
		</table>
		<p class="form-note">토스페이먼츠 테스트 결제라 실제로 돈이 나가지 않아요. 결제가 승인되면 주문이 저장돼요.</p>
		<p id="notice" class="notice warn" role="status"></p>
	</section>

	<div class="btn-row">
		<a href="../order/orderForm.jsp" class="btn btn-lg">주문서로 돌아가기</a>
		<button type="button" id="pay" class="btn btn-black btn-lg btn-wide"
			data-key="${clientKey}" data-order="${pay.orderId}" data-amount="${pay.amount}"
			data-name="<c:out value="${pay.orderName}"/>"><fmt:formatNumber value="${pay.amount}" pattern="#,###"/>원 카드 결제</button>
	</div>
</div>
</main>
<%@ include file="../common/footer.jsp" %>

<!-- 토스페이먼츠 결제창 (API 개별 연동 키 → payment().requestPayment) -->
<script src="https://js.tosspayments.com/v2/standard"></script>
<script>
const button = document.getElementById("pay");
button.onclick = async () => {
    button.disabled = true;
    try {
        const toss = TossPayments(button.dataset.key);
        const payment = toss.payment({customerKey: TossPayments.ANONYMOUS});
        await payment.requestPayment({
            method: "CARD",
            amount: {currency: "KRW", value: Number(button.dataset.amount)},
            orderId: button.dataset.order,
            orderName: button.dataset.name,
            // 성공하면 주문 저장 화면으로, 취소·실패하면 /pg/fail 로 (토스가 paymentKey, orderId, amount를 붙여 준다)
            successUrl: new URL("../order/orderSave.jsp", location.href).href,
            failUrl: new URL("fail", location.href).href
        });
    } catch (error) {
        document.getElementById("notice").textContent = error.message || "결제창을 열 수 없어요.";
    } finally {
        button.disabled = false;
    }
};
</script>
</body>
</html>
