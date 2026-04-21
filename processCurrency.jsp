<%-- 
    Document   : processCurrency
    Created on : 21 Apr 2026, 4:00:36 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Conversion Result</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <%! 
        // Logic remains the same as previously confirmed
        final double USD = 0.25;
        final double EURO = 0.21;
        final double JPY = 40.0;
        final double SGD = 0.32;

        private double calculateRate(String currency, int amount) {
            if (currency.equals("1")) return amount * USD;
            else if (currency.equals("2")) return amount * EURO;
            else if (currency.equals("3")) return amount * JPY;
            else return amount * SGD;
        }
    %>

    <%
        String type = request.getParameter("currencyType");
        String amtStr = request.getParameter("amount");
        
        int amount = 0;
        double total = 0.0;
        String currencyLabel = "";

        if (amtStr != null && type != null) {
            amount = Integer.parseInt(amtStr);
            total = calculateRate(type, amount);
            if (type.equals("1")) currencyLabel = "USD";
            else if (type.equals("2")) currencyLabel = "EURO";
            else if (type.equals("3")) currencyLabel = "JPY";
            else currencyLabel = "SGD";
        }
    %>

    <div class="container">
        <h1>JSP Application Result</h1>
        
        <div class="result-grid">
            
            <div class="result-box">
                <h3>Conversion Result</h3>
                <div class="result-group">
                    <label>Amount in Ringgit Malaysia(RM):</label>
                    <p><%= amount %></p>
                </div>              
                <div class="result-group">
                    <label>Converted to (USD):</label>
                    <p><strong><%= String.format("%.2f", total) %> <%= currencyLabel %></strong></p>
                </div>
            </div>
            
        </div>
        
        <div class="button-group">
            <button onclick="window.history.back()" class="btn-back">Back to Converter</button>
        </div>
    </div>
</body>
</html>