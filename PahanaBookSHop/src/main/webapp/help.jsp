<%-- 
    Document   : help.jsp
    Created on : Jul 27, 2025, 10:23:08 AM
    Author     : Nichalas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Help - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
</head>
<body class="dashboard-bg">
    <div class="sidebar">
        <div class="sidebar-logo-placeholder">Pahana Edu</div>
        <h2>Pahana Edu</h2>
        <ul>
            <li><a href="UserServlet">Home</a></li>
            <li><a href="CategoryServlet">Categories</a></li>
            <li><a href="BookServlet/">Books</a></li>
            <li><a href="CartServlet">Cart</a></li>
            <li><a href="help.jsp" class="active">Help</a></li>
            <li><a href="LogoutServlet">Logout</a></li>
        </ul>
    </div>
    <div class="dashboard-content">
        <h1>Help & Support</h1>
        <div class="help-section">
            <h2>How to use Pahana Edu Bookshop</h2>
            <p>Welcome to Pahana Edu Bookshop! Here's how to get started:</p>
            <ul>
                <li><strong>Browse Categories:</strong> Explore books by category</li>
                <li><strong>Search Books:</strong> Find specific books using the search feature</li>
                <li><strong>Add to Cart:</strong> Click "Add to Cart" on any book you want to purchase</li>
                <li><strong>Checkout:</strong> Review your cart and proceed to checkout</li>
                <li><strong>View Orders:</strong> Check your order history and status</li>
            </ul>
            <p>If you need further assistance, please contact our support team.</p>
        </div>
    </div>
</body>
</html>
