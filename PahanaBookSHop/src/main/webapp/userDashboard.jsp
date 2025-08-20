<%-- 
    Document   : userDashboard
    Created on : Jul 27, 2025, 10:26:08 AM
    Author     : Nichalas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
    if (username == null || !"user".equals(role)) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
</head>
<body class="dashboard-bg">
    <div class="sidebar">
        <div class="sidebar-logo-placeholder">
            <img src="CSS/Pahana_Book.png" alt="logo" height="100px" width="100px">
        </div>
        <h2>Pahana Edu</h2>
        <ul>
            <li><a href="<%= request.getContextPath() %>/UserDashboardServlet" class="active">Home</a></li>
            <li><a href="<%= request.getContextPath() %>/CategoryServlet">Categories</a></li>
            <li><a href="<%= request.getContextPath() %>/BookServlet/">Books</a></li>
            <li><a href="<%= request.getContextPath() %>/CartServlet">Cart</a></li>
            <li><a href="<%= request.getContextPath() %>/LogoutServlet">Logout</a></li>
        </ul>
    </div>
    <div class="dashboard-content">
        <h1>Welcome, <%= username %>!</h1>
        <div class="dashboard-cards">
            <div class="dashboard-card purple">
                <div class="card-title">Browse Categories</div>
                <div class="card-value">Select your favorite books</div>
            </div>
            <div class="dashboard-card blue">
                <div class="card-title">Your Cart</div>
                <div class="card-value">Quick access to checkout</div>
            </div>
        </div>
        <div class="dashboard-note">
            <p>Explore our collection, add books to your cart, and enjoy reading!</p>
        </div>
    </div>
</body>
</html>
