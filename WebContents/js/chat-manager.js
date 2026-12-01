"use strict";

// 1:1 문의 관리자 화면(admin/inquiry.jsp) - 수업 예제 shop-chat/manager.js 방식
const token = document.body.dataset.token;
const room = document.body.dataset.room;
const rooms = document.querySelector("#rooms");
const messages = document.querySelector("#messages");
const form = document.querySelector("#send");
const statusElement = document.querySelector("#status");

async function loadRooms() {
    const query = new URLSearchParams({ role: "manager", action: "rooms", room });
    const response = await fetch("../inquiry/chat.jsp?" + query);
    if (!response.ok) throw new Error("문의 목록을 불러오지 못했습니다.");

    const html = await response.text();
    if (html !== rooms.dataset.lastResponse) {
        rooms.dataset.lastResponse = html;
        rooms.innerHTML = html;
    }
}

async function loadMessages() {
    const query = new URLSearchParams({ role: "manager", action: "messages", room });
    const response = await fetch("../inquiry/chat.jsp?" + query);
    if (response.status === 404) throw new Error("문의 목록에서 고객을 다시 선택해 주세요.");
    if (!response.ok) throw new Error("대화를 불러오지 못했습니다.");

    const html = await response.text();
    if (html !== messages.dataset.lastResponse) {
        messages.dataset.lastResponse = html;
        const nearBottom = messages.scrollHeight - messages.scrollTop - messages.clientHeight < 45;
        messages.innerHTML = html;
        if (nearBottom) messages.scrollTop = messages.scrollHeight;
    }
}

// 고객을 선택하면 admin/inquiry.jsp가 답변 폼을 보여준다.
if (form) {
    const messageInput = form.elements.message;
    const sendButton = form.querySelector("button");

    form.addEventListener("submit", async (event) => {
        event.preventDefault();
        const message = messageInput.value.trim();
        if (!message || sendButton.disabled) return;

        sendButton.disabled = true;
        messageInput.readOnly = true;
        try {
            const response = await fetch("../inquiry/chat.jsp", {
                method: "POST",
                body: new URLSearchParams({ role: "manager", action: "send", room, token, message })
            });
            if (!response.ok) throw new Error("답변을 보내지 못했습니다.");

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
}

// 불러오기에 실패했다가 다시 되면 안내 문구를 지운다.
let pollFailed = false;
async function pollChat() {
    try {
        await loadRooms();
        if (messages) await loadMessages();
        if (pollFailed) statusElement.textContent = "";
        pollFailed = false;
    } catch (error) {
        statusElement.textContent = error.message;
        pollFailed = true;
    }
    setTimeout(pollChat, 2000);
}

pollChat();
