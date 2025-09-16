<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Admin Details</title>
</head>
<body>
    <%
        HttpSession sessionVar = request.getSession();
        Integer adminId = (Integer) sessionVar.getAttribute("adminId");
        String adminName = (String) sessionVar.getAttribute("adminName");
        String adminUsername = (String) sessionVar.getAttribute("adminUsername");
        String adminPassword = (String) sessionVar.getAttribute("adminPassword");
    %>

    <h2>Update Admin Details</h2>
    <form action="updateAdminProfile" method="post">
        <input type="hidden" name="adminId" value="<%= adminId %>">
        
        <label for="name">Name:</label>
        <input type="text" id="name" name="adminName" value="<%= adminName %>" required><br><br>
        
        <label for="username">Username:</label>
        <input type="text" id="username" name="adminUsername" value="<%= adminUsername %>" required><br><br>
        
        <label for="password">Password:</label>
        <input type="password" id="password" name="adminPassword" value="<%= adminPassword %>" required><br><br>
        
        <button type="submit">Update</button>
    </form>
</body>
</html>