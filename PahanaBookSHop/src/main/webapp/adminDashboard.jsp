<%-- 
    Document   : adminDashboard
    Created on : Jul 27, 2025, 10:14:02 AM
    Author     : Nichalas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
    if (username == null || !"admin".equals(role)) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
</head>
<body class="dashboard-bg">
    <div class="sidebar">
        <div class="sidebar-logo-placeholder">
            <img src="CSS/Pahana_Book.png" alt="logo" height="100px" width="100px">
        </div>
        <h2>Pahana Edu</h2>
        <ul>
            <li><a href="<%= request.getContextPath() %>/AdminDashboardServlet" class="active">Dashboard</a></li>
            <li><a href="<%= request.getContextPath() %>/CategoryServlet">Categories</a></li>
            <li><a href="<%= request.getContextPath() %>/BookServlet">Books</a></li>
            <li><a href="<%= request.getContextPath() %>/UserServlet">Users</a></li>
            <li><a href="<%= request.getContextPath() %>/LogoutServlet">Logout</a></li>
        </ul>
    </div>
    <div class="dashboard-content">
        <h1>Welcome, <%= username %>!</h1>
        <div class="dashboard-cards">
            <div class="dashboard-card purple">
                <div class="card-title">Total Books</div>
                <div class="card-value"><%= request.getAttribute("bookCount")%></div>
            </div>
            <div class="dashboard-card blue">
                <div class="card-title">Categories</div>
                <div class="card-value"><%= request.getAttribute("categoryCount")%></div>
            </div>
            <div class="dashboard-card green">
                <div class="card-title">Total Sales</div>
                <div class="card-value"><%= request.getAttribute("sales")%></div>
            </div>
            <div class="dashboard-card orange">
                <div class="card-title">Most Sold Book</div>
                <div class="card-value"><%= request.getAttribute("booksale")%></div>
            </div>
        </div>
        <div class="dashboard-note">
            <p>This is your admin dashboard. Use the sidebar to manage categories, books, users, and view sales reports.</p>
        </div>
    </div>
</body>
</html>

