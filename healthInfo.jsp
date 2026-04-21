<%-- 
    Document   : healthInfo
    Created on : 21 Apr 2026, 8:43:56 pm
    Author     : User
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<link rel="stylesheet" type="text/css" href="/styles/styles.css">
<%@ include file="header.jsp" %>

<h2>BMI Categories</h2>

<%
    ArrayList<String> categories = new ArrayList<>();
    categories.add("Underweight: BMI < 18.5");
    categories.add("Normal: 18.5 ≤ BMI ≤ 25");
    categories.add("Overweight: BMI > 25");

    out.println("<table>");
    out.println("<tr><th>Category</th></tr>");
    for (String category : categories) {
        out.println("<tr><td>" + category + "</td></tr>");
    }
    out.println("</table>");
%>

<%@ include file="footer.jsp" %>