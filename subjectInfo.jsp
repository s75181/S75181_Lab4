<%-- 
    Document   : subjectInfo
    Created on : 21 Apr 2026, 4:47:21 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="style.css">
    <meta charset="UTF-8">
    <title>Subject Information</title>
</head>
<body>
            <label>Code: <%= request.getParameter("code") %></label>
            <label>Subject: <%= request.getParameter("subject") %></label>
            <label>Credit: <%= request.getParameter("credit") %></label>
</body>
</html>