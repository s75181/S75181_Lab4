<%-- 
    Document   : bmiCalculator
    Created on : 21 Apr 2026, 8:24:59 pm
    Author     : User
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<link rel="stylesheet" type="text/css" href="/styles/styles.css">
<%@ include file="header.jsp" %>

<h2>BMI Calculator</h2>

<form action="processBMI.jsp" method="post">
    <label for="weight">Weight (kg):</label>
    <input type="text" name="weight" required /><br />
    
    <label for="height">Height (m):</label>
    <input type="text" name="height" required /><br />
    
    <input type="submit" value="Calculate BMI" />
</form>

<%@ include file="footer.jsp" %> <!-- Include footer -->