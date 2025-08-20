<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Pahana Edu Bookshop - Login</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
</head>
<body class="login-bg">
    <div class="login-container">
        <div class="login-left">
            <div class="sidebar-logo-placeholder">
                <img src="CSS/Pahana_Book.png" alt="logo" height="100px" width="100px">
            </div>
            <h1>Welcome to Pahana Edu Bookshop</h1>
            <p>Your smart and secure bookshop management system.</p>
            <p class="signup-link">Don't have an account? <a href="signup.jsp">Sign up here</a></p>
        </div>
        <div class="login-right">
            <form action="LoginServlet" method="post" class="login-form">
                <h2>Login to Your Account</h2>
                <% String error = (String) request.getAttribute("error"); %>
                <c:if test="${not empty error}">
                    <div class="error-message">${error}</div>
                </c:if>
                <label for="username">Username</label>
                <input type="text" name="username" required placeholder="Enter your username">
                <label for="password">Password</label>
                <input type="password" name="password" required placeholder="Enter your password">
                <button type="submit" class="login-btn">Login</button>

            </form>


        </div>
    </div>
</body>
</html>
