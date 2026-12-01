<%@ page pageEncoding="UTF-8"%>
<%
	// 주소창에 /campmall/ 만 입력했을 때 열리는 파일 → 메인 화면(main/main.jsp)으로 보낸다.
	// 화면 JSP는 기능별 폴더에 있다: main, member, product, cart, order, inquiry, ai, admin (공통 조각은 common)
	response.sendRedirect("main/main.jsp");
%>
