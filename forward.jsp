<%-- 
    Document   : forward
    Created on : 21 Apr 2026, 7:10:05 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="style.css">
    <meta charset="UTF-8">
    <title>Using JSP Standard Action (Forward)</title>
</head>
<body>
    <div class="container">
        <h1>Task 4: JSP Forward</h1>
        <div class="card">
            <h2 class="form-title">Forwarding User Information...</h2>
            
            <%-- Standard Action to forward to forwardInfo.jsp --%>
            <jsp:forward page="forwardInfo.jsp">
                <jsp:param name="uname" value="Wan Nural Jawahir Hj Wan Yussof" />
                <jsp:param name="email" value="wannurwy@umt.edu.my" />
                <jsp:param name="nationality" value="Malaysia" />
                <jsp:param name="background" value="Lecturer" />
            </jsp:forward>
        </div>
    </div>
</body>
</html>