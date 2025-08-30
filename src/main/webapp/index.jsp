<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    // Check if user is already logged in
    String username = (String) session.getAttribute("username");
    if (username != null) {
        // User is already logged in, redirect to welcome page
        response.sendRedirect("welcome.jsp");
    } else {
        // User is not logged in, redirect to login page
        response.sendRedirect("login.jsp");
    }
%>
