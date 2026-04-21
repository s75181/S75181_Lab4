<%-- 
    Document   : forwardInfo
    Created on : 21 Apr 2026, 7:24:09 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="style.css">
    <meta charset="UTF-8">
    <title>Forwarded Information</title>
</head>
<body>
    <div class="container">
        <h1>Using jsp:forward to display user info</h1>
        
        <div class="result-box">
            <h3>Forwarded Info</h3>
            
            <% 
                // Retrieve forwarded parameters
                String name = request.getParameter("uname");
                String email = request.getParameter("email");
                String nationality = request.getParameter("nationality");
                String background = request.getParameter("background");
            %>

                <label>Name: <%= name %></label>
                <label>Email: <%= email %></label>
                <label>Nationality: <%= nationality %></label>
                <label>Background: <%= background %></label>
        </div>    
    </div>
</body>
</html>