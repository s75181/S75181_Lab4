<%-- 
    Document   : processInsuranceQuo
    Created on : 21 Apr 2026, 7:54:32 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="style.css">
    <meta charset="UTF-8">
    <title>Insurance Results</title>
</head>
<body>
    <div class="container">
        <h1>Insurance Quotation Results</h1>

        <% 
            // 1. Retrieve data
            String icno = request.getParameter("icno");
            String name = request.getParameter("name");
            String coverage = request.getParameter("coverage");
            double price = Double.parseDouble(request.getParameter("price"));
            double ncd = Double.parseDouble(request.getParameter("ncd"));

            // 2. Logic
            double rate = ("comprehensive".equals(coverage)) ? 0.05 : 0.03;
            double insurance = price * rate;
            double discount = insurance * ncd;
            double afterNCD = insurance - discount;
            double sst = afterNCD * 0.08;
            double finalAmount = afterNCD + sst;
        %>

        <div class="result-grid">
            <div class="result-box">
                <div class="result-group">
                    <label>IC Number:</label>
                    <p><%= icno %></p>
                </div>
                <div class="result-group">
                    <label>Name:</label>
                    <p><%= name %></p>
                </div>
                <div class="result-group">
                    <label>Coverage:</label>
                    <p><%= ("comprehensive".equals(coverage) ? "Comprehensive" : "Third Party") %></p>
                </div>
            </div>

            <div class="result-box">
                <div class="result-group">
                    <label>Base Premium:</label>
                    <p>RM <%= String.format("%.2f", insurance) %></p>
                </div>
                <div class="result-group">
                    <label>NCD Discount:</label>
                    <p>-RM <%= String.format("%.2f", discount) %></p>
                </div>
                <div class="result-group">
                    <label>SST (8%):</label>
                    <p>RM <%= String.format("%.2f", sst) %></p>
                </div>
                <hr>
                <div class="result-group">
                    <label>Total Premium:</label>
                    <p><strong>RM <%= String.format("%.2f", finalAmount) %></strong></p>
                </div>
            </div>
        </div>

        <div class="button-group">
            <button onclick="window.history.back()" class="btn-back">Back</button>
        </div>
    </div>
</body>
</html>