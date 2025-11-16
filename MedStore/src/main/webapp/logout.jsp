<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
    // End the user session
    session.invalidate();

    // Redirect to home page after logout
    response.sendRedirect("index.jsp");
%>
