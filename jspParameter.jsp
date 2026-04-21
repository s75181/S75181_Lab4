<%-- 
    Document   : jspParameter
    Created on : 21 Apr 2026, 4:40:12 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="style.css">
    <meta charset="UTF-8">
    <title>Using JSP Standard Action</title>
</head>
<body>
    <div class="container">
        <h1>Using jsp:include and jsp:param to display information on JSP Page</h1>
        <div class="card">
            <h2 class="form-title">Calling SubjectInfo.Jsp Page</h2>

            <% 
                // Data to be passed
                String sCode = "CSE3023";
                String sSubject = "Web-based Application Development";
                String sCredit = "3(2+1)";
            %>
            
            <%-- Standard Action to include and pass parameters --%>
            <jsp:include page="subjectInfo.jsp" flush="true">
                <jsp:param name="code" value="<%= sCode %>" />
                <jsp:param name="subject" value="<%= sSubject %>" />
                <jsp:param name="credit" value="<%= sCredit %>" />
            </jsp:include>
        </div>
    </div>
</body>
</html>