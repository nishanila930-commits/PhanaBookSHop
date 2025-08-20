<%@ page import="beans.CartItem" %>
<%@ page import="java.util.List" %><%--
    Document   : cart
    Created on : Jul 27, 2025, 10:19:20 AM
    Author     : Nichalas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"user".equals(role)) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
</head>
<body class="dashboard-bg">
    <div class="sidebar">
        <div class="sidebar-logo-placeholder">
            <img src="CSS/Pahana_Book.png" alt="logo" height="100px" width="100px">
        </div>
        <h2>Pahana Edu</h2>
        <ul>
            <li><a href="<%= request.getContextPath() %>/UserServlet">Home</a></li>
            <li><a href="<%= request.getContextPath() %>/CategoryServlet">Categories</a></li>
            <li><a href="<%= request.getContextPath() %>/BookServlet/">Books</a></li>
            <li><a href="<%= request.getContextPath() %>/CartServlet" class="active">Cart</a></li>
            <li><a href="<%= request.getContextPath() %>/LogoutServlet">Logout</a></li>
        </ul>
    </div>
    <div class="dashboard-content">
        <h2>Your Cart</h2>
        <table class="styled-table">
            <thead>
                <tr>
                    <th>Book</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Subtotal</th>
                    <th>Status</th>
                    <th>Remove</th>
                </tr>
            </thead>
            <tbody>
            <%
                List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
                double total = 0;

                if (cartItems != null && !cartItems.isEmpty()) {
                    for (CartItem item : cartItems) {
                        if (!"purchased".equals(item.getStatus())) {
                            total += item.getSubTotal();
                        }
            %>

            <tr>
                <td><%= item.getBookTitle() %></td>
                <td><%= item.getQuantity() %></td>
                <td><%= item.getPrice() %></td>
                <td><%= item.getSubTotal() %></td>
                <td><%= item.getStatus() %></td>
                <td>
                    <form action="<%= request.getContextPath() %>/CartServlet/remove" method="post" style="display:inline;">
                        <input type="hidden" name="removeBookId" value="<%= item.getId() %>">
                        <% if ("purchased".equals(item.getStatus())) { %>
                        <button type="submit" hidden>Remove</button>
                        <% } else { %>
                        <button type="submit">Remove</button>
                        <% } %>
                    </form>
                </td>
            </tr>

            <%
                }
            } else {
            %>
            <tr><td colspan="6">Your cart is empty</td></tr>
            <%
                }
            %>
            </tbody>
        </table>

        <div class="cart-total">
            <strong>Total: <%= total %></strong>
        </div>

        <form action="<%= request.getContextPath() %>/BillServlet" method="post">
            <%
                if (cartItems != null) {
                    for (CartItem item : cartItems) {
                        if (!"purchased".equals(item.getStatus())) {
            %>
            <input type="hidden" name="id[]" value="<%= item.getId() %>">
            <input type="hidden" name="book[]" value="<%= item.getBookTitle() %>">
            <input type="hidden" name="quantity[]" value="<%= item.getQuantity() %>">
            <input type="hidden" name="price[]" value="<%= item.getPrice() %>">
            <input type="hidden" name="subtotal[]" value="<%= item.getSubTotal() %>">
            <%
                    }
                }
            %>
            <input type="hidden" name="total" value="<%= total %>">
            <%
                }
            %>
            <% if (total == 0.0){ %>
                    <button type="submit" hidden class="login-btn">Checkout & Print Bill</button>
            <% } else { %>
                <button type="submit" class="login-btn">Checkout & Print Bill</button>
            <%
                }
            %>


        </form>


    </div>
</body>
</html>
