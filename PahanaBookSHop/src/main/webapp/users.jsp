<%@ page import="servlets.UserServlet" %>
<%@ page import="java.util.List" %>
<%@ page import="beans.User" %>
<%--
    Document   : users
    Created on : Jul 27, 2025, 10:26:41 AM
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
    <title>Users - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
    <style>
        /* Common button style */
        .btn {
            padding: 6px 14px;

            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        /* Reset password button */
        .btn-reset {
            background-color: #6e39a7;
            margin-top: 4px;/* purple */
            color: white;
        }

        .btn-reset:hover {
            background-color: #581f95;
        }

        /* Delete button */
        .btn-delete {
            background-color: #dc3545;
            margin-left: 4px;/* red */
            color: white;
        }

        .btn-delete:hover {
            background-color: #b02a37;
        }

        /* Input field inside table */
        .styled-table input[type="password"] {
            padding: 5

    </style>
</head>

<body class="dashboard-bg">
<!-- Sidebar Navigation -->
<div class="sidebar">
    <div class="sidebar-logo-placeholder">
        <img src="CSS/Pahana_Book.png" alt="logo" height="100px" width="100px">
    </div>
    <h2>Pahana Edu</h2>
    <ul>
        <li><a href="<%= request.getContextPath() %>/AdminDashboardServlet">Dashboard</a></li>
        <li><a href="<%= request.getContextPath() %>/CategoryServlet">Categories</a></li>
        <li><a href="<%= request.getContextPath() %>/BookServlet/">Books</a></li>
        <li><a href="<%= request.getContextPath() %>/UserServlet" class="active">Users</a></li>
        <li><a href="<%= request.getContextPath() %>/LogoutServlet">Logout</a></li>
    </ul>
</div>

<!-- Main Content Area -->
<div class="dashboard-content">
    <h2>Manage Users</h2>

    <!-- Users Table -->
    <table class="styled-table">
        <thead>
        <tr>
            <th>Username</th>
            <th>Reset Password</th>
            <th>Delete</th>
        </tr>
        </thead>

        <tbody>
        <%
            List<User> users = (List<User>) request.getAttribute("users");
            if (users != null) {
                for (User user : users) {
        %>
        <tr>
            <td><%= user.getUsername() %></td>
            <td>
                <form action="PasswordResetServlet" method="post" style="display:inline;">
                    <input type="hidden" name="userId" value="<%= user.getId() %>">
                    <input type="password" name="newPassword" placeholder="New password" required style="padding:5px 8px; border-radius:6px; border:1px solid #ddd; font-size:14px;">
                    <button type="submit" class="btn btn-reset">Change</button>
                </form>
            </td>
            <td>
                <form action="UserServlet" method="post" style="display:inline;">
                    <input type="hidden" name="deleteUserId" value="<%= user.getId() %>">
                    <button type="submit" class="btn btn-delete" onclick="return confirm('Are you sure you want to delete this user?');">Delete</button>
                </form>
            </td>

        </tr>
        <%
            }
        } else {
        %>
        <tr>
            <td colspan="4">No users found.</td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
