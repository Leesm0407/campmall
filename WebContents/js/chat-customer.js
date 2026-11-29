"use strict";

// 1:1 문의 고객 화면(inquiry.jsp) - 수업 예제 shop-chat/customer.js 방식
// 서버(chat.jsp)는 로그인한 회원 아이디로 어떤 문의방인지 확인한다.
const token = document.body.dataset.token;
const messages = document.querySelector("#messages");
const form = document.querySelector("#send");
const statusElement = document.querySelector("#status");
const messageInput = form.elements.message;
const sendButton = form.querySelector("button");

async function loadMessages() {
    const response = await fetch("chat.jsp?role=customer&action=messages");
    if (response.status === 401) throw new Error("로그인이 끝났습니다. 다시 로그인해 주세요.");
    if (!response.ok) throw new Error("대화를 불러오지 못했습니다.");

    const html = await response.text();
    if (html !== messages.dataset.lastResponse) {
        messages.dataset.lastResponse = html;
        const nearBottom = messages.scrollHeight - messages.scrollTop - messages.clientHeight < 45;
        messages.innerHTML = html;
        if (nearBottom) messages.scrollTop = messages.scrollHeight;
    }
}

form.addEventListener("submit", async (event) => {
    event.preventDefault();
    const message = messageInput.value.trim();
    if (!message || sendButton.disabled) return;

    sendButton.disabled = true;
    messageInput.readOnly = true;
    try {
        const response = await fetch("chat.jsp", {
            method: "POST",
            body: new URLSearchParams({ role: "customer", action: "send", token, message })
        });
        if (response.status === 503) throw new Error("문의가 많아 지금은 접수할 수 없습니다. 잠시 후 다시 시도해 주세요.");
        if (!response.ok) throw new Error("문의를 보내지 못했습니다.");

        messageInput.value = "";
        statusElement.textContent = "";
        await loadMessages();
        messages.scrollTop = messages.scrollHeight;
    } catch (error) {
        statusElement.textContent = error.message;
    } finally {
        sendButton.disabled = false;
        messageInput.readOnly = false;
        messageInput.focus();
    }
});

// 조회가 끝난 뒤 다음 조회를 예약한다.
// 불러오기에 실패했다가 다시 되면 안내 문구를 지운다.
let pollFailed = false;
async function pollMessages() {
    try {
        await loadMessages();
        if (pollFailed) statusElement.textContent = "";
        pollFailed = false;
    } catch (error) {
        statusElement.textContent = error.message;
        pollFailed = true;
    }
    setTimeout(pollMessages, 2000);
}

pollMessages();
