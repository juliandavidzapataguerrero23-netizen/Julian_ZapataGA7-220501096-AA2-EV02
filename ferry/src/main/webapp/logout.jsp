<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    session.invalidate(); // elimina la sesión actual
    response.sendRedirect("login.jsp");
%>