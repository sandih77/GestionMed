<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<% 
    String user = (String) session.getAttribute("user"); 
    String role = (String) session.getAttribute("role"); 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>Welcome <%= user %>, role : <%= role %></h1>
    <ul>
        <li><a href="<%= request.getContextPath() %>/patient">Gestion des patients</a></li>
        <li><a href="<%= request.getContextPath() %>/logout">Se deconnecter</a></li>
    </ul>
</body>
</html>