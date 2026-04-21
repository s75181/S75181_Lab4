<%-- 
    Document   : processBMI
    Created on : 21 Apr 2026, 8:37:29 pm
    Author     : User
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<link rel="stylesheet" type="text/css" href="/styles/styles.css">
<%@ include file="header.jsp" %>

<%
    String weightStr = request.getParameter("weight");
    String heightStr = request.getParameter("height");

    if (weightStr != null && heightStr != null) {
        try {
            double weight = Double.parseDouble(weightStr);
            double height = Double.parseDouble(heightStr);

            if (height == 0) {
                out.println("<p>Height cannot be zero.</p>");
            } else {
                // BMI Calculation
                double bmi = weight / (height * height);
                String category = "";

                if (bmi < 18.5) {
                    category = "Underweight";
                } else if (bmi <= 25) {
                    category = "Normal";
                } else {
                    category = "Overweight";
                }

                // Forward with parameters using <jsp:param>
                %>
                <jsp:forward page="resultBMI.jsp">
                    <jsp:param name="bmi" value="<%= bmi %>" />
                    <jsp:param name="category" value="<%= category %>" />
                </jsp:forward>
                <%
            }
        } catch (NumberFormatException e) {
            out.println("<p>Please enter valid numbers for weight and height.</p>");
        }
    }
%>

<%@ include file="footer.jsp" %>