<%-- 
    Document   : resultBMI
    Created on : 21 Apr 2026, 8:43:14 pm
    Author     : User
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<link rel="stylesheet" type="text/css" href="/styles/styles.css">

<%@ include file="header.jsp" %>

<h2>BMI Result</h2>

<%
    String bmiStr = request.getParameter("bmi");
    String category = request.getParameter("category");

    if (bmiStr != null && category != null) {
        double bmi = Double.parseDouble(bmiStr);
        out.println("<p>Your BMI: " + String.format("%.2f", bmi) + "</p>");
        out.println("<p>Category: " + category + "</p>");
    } else {
        out.println("<p>Invalid data. Please try again.</p>");
    }
%>

<%@ include file="footer.jsp" %>