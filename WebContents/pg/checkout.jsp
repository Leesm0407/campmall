<%@ page contentType="text/html; charset=UTF-8" %>
<!doctype html><html lang="ko"><meta charset="utf-8"><title>주문서</title>
<h1>주문서</h1><p>강의 노트 1권 · 5,000원</p>
<button id="pay" data-key="${clientKey}" data-order="${orderId}" data-amount="${amount}">테스트 카드 결제</button>
<p id="notice" role="status"></p>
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
            orderName: "강의 노트 1권",
            successUrl: new URL("success", location.href).href,
            failUrl: new URL("fail", location.href).href
        });
    } catch (error) {
        document.getElementById("notice").textContent = error.message || "결제창을 열 수 없습니다.";
    } finally {
        button.disabled = false;
    }
};
</script></html>
