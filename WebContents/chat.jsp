<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.util.*,java.time.*,java.time.format.DateTimeFormatter" trimDirectiveWhitespaces="true" %>
<%!
    // 1:1 문의 채팅 서버 - 수업 예제 shop-chat/chat.jsp 방식
    // 고객 화면(inquiry.jsp)과 관리자 화면(admin/inquiry.jsp)이 2초마다 이 JSP를 불러 대화를 주고받는다.
    // 대화는 이 JSP의 메모리(conversations)에 저장한다 → 톰캣을 다시 시작하면 지워진다.
    // 예제와 달라진 점: 고객은 로그인한 회원(아이디로 문의방 구분), 매니저는 관리자(admin) 로그인으로 확인
    private static final DateTimeFormatter CLOCK =
        DateTimeFormatter.ofPattern("MM.dd HH:mm").withZone(ZoneId.of("Asia/Seoul"));

    private static class Message {
        final boolean fromManager;
        final String text;
        final String time = CLOCK.format(Instant.now());

        Message(boolean fromManager, String text) {
            this.fromManager = fromManager;
            this.text = text;
        }
    }

    private static class Conversation {
        final String userId;
        final String userName;
        final Deque<Message> messages = new ArrayDeque<>();

        Conversation(String userId, String userName) {
            this.userId = userId;
            this.userName = userName;
        }

        // 마지막 메시지가 고객 것이면 답변 대기
        boolean waiting() {
            return !messages.isEmpty() && !messages.peekLast().fromManager;
        }
    }

    private final Map<String, Conversation> conversations = new LinkedHashMap<>();

    private String escape(String text) {
        return text.replace("&", "&amp;").replace("<", "&lt;")
                   .replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    request.setCharacterEncoding("UTF-8");
    response.setHeader("Cache-Control", "no-store");
    String loginId = (String) session.getAttribute("LOGIN");
    boolean manager = "manager".equals(request.getParameter("role"));
    boolean post = "POST".equals(request.getMethod());
    String action = request.getParameter("action");

    // 로그인한 회원만, 매니저 화면은 관리자만 (관리자는 고객 문의방을 만들지 않는다)
    if (loginId == null) {
        response.sendError(401);
        return;
    }
    if (manager != "admin".equals(loginId)) {
        response.sendError(403);
        return;
    }

    if (post) {
        String token = (String) session.getAttribute("chatToken");
        if (token == null || !token.equals(request.getParameter("token"))) {
            response.sendError(403);
            return;
        }
    }

    String room = manager ? request.getParameter("room") : loginId;
    if (room != null && room.isEmpty()) {
        room = null;   // 매니저가 아직 고객을 고르지 않음
    }
    if (manager && room != null && !room.matches("[A-Za-z0-9_]{1,20}")) {
        response.sendError(400);
        return;
    }

    synchronized (conversations) {
        if (manager && !post && "rooms".equals(action)) {
            if (conversations.isEmpty()) {
                out.print("<p class='empty'>아직 접수된 문의가 없습니다.</p>");
            }
            for (Conversation c : conversations.values()) {
                String selected = c.userId.equals(room) ? " aria-current='true'" : "";
                out.print("<a" + selected + " href='inquiry.jsp?room=" + escape(c.userId) + "'>"
                          + "<b>" + escape(c.userName) + "</b> <span class='room-id'>" + escape(c.userId) + "</span>"
                          + (c.waiting() ? "<span class='room-wait'>답변 대기</span>" : "")
                          + "<small>" + c.messages.peekLast().time + "</small></a>");
            }
            return;
        }

        Conversation conversation = conversations.get(room);
        if (manager && conversation == null) {
            response.sendError(404);
            return;
        }

        if (post) {
            String message = request.getParameter("message");
            if (!"send".equals(action) || message == null || message.trim().isEmpty()
                    || message.length() > 500) {
                response.sendError(400);
                return;
            }
            if (conversation == null) {
                if (conversations.size() >= 200) {
                    response.sendError(503);
                    return;
                }
                conversation = new Conversation(loginId, (String) session.getAttribute("NAME"));
                conversations.put(room, conversation);
            }
            if (conversation.messages.size() >= 100) {
                conversation.messages.removeFirst();
            }
            conversation.messages.addLast(new Message(manager, message.trim()));

            // 답변을 기다리는 문의 수 → 관리자 왼쪽 메뉴(sidebar.jsp)에 숫자로 표시
            int waiting = 0;
            for (Conversation c : conversations.values()) {
                if (c.waiting()) waiting++;
            }
            application.setAttribute("chatWaiting", waiting);
            response.setStatus(204);
            return;
        }

        if (conversation == null) {
            out.print("<p class='empty'>상품, 주문, 배송에 대해 궁금한 점을 남겨 주세요.</p>");
            return;
        }

        for (Message message : conversation.messages) {
            String sender = message.fromManager ? "모닥 매니저" : escape(conversation.userName);
            String alignment = manager == message.fromManager ? " own" : "";
            out.print("<article class='message" + alignment + "'><small>" + sender + " · "
                    + message.time + "</small><p>" + escape(message.text) + "</p></article>");
        }
    }
%>
