<%-- 
    Document   : passwordReset
    Created on : Jul 27, 2025, 10:24:55 AM
    Author     : Nichalas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"admin".equals(role)) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Password Reset - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
</head>
<body class="dashboard-bg">
    <div class="dashboard-content">
        <h2>Reset User Password</h2>
        <form action="../PasswordResetServlet" method="post">
            <label>User ID:</label>
            <input type="text" name="userId" required>
            <label>New Password:</label>
            <input type="password" name="newPassword" required>
            <button type="submit" class="login-btn">Reset Password</button>
        </form>
    </div>
</body>
</html>
