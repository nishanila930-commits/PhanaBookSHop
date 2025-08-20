<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="beans.CartItem" %>
<%
    String role = (String) session.getAttribute("role");
    if (role == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
    Double total = (Double) request.getAttribute("total");
    if (total == null) {
        total = 0.0;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Bill / Receipt - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
    <style>
        .bill-container {
            max-width: 540px;
            background: #fff;
            margin: 30px auto;
            border-radius: 10px;
            box-shadow: 0 4px 24px rgba(110,57,167,0.09);
            padding: 28px 36px;
        }
        .bill-logo {
            width: 90px;
            display: block;
            margin: 0 auto 16px auto;
        }
        .bill-title {
            text-align: center;
            font-size: 2rem;
            color: #6e39a7;
            margin-bottom: 8px;
        }
        .bill-table {
            width: 100%;
            margin: 18px 0;
        }
        .bill-table th, .bill-table td {
            border-bottom: 1px solid #eee;
            padding: 7px 0;
            text-align: left;
        }
        .bill-total-row td {
            font-weight: bold;
            color: #6e39a7;
        }
        .print-btn {
            display: block;
            margin: 20px auto 0 auto;
            background: #8d53db;
            color: #fff;
            border: none;
            border-radius: 7px;
            padding: 12px 36px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 3px 12px rgba(110,57,167,0.08);
        }
        .print-btn:hover {
            background: #6e39a7;
        }
    </style>
</head>
<body class="dashboard-bg">
<div class="bill-container">
    <div class="sidebar-logo-placeholder">
        <img src="CSS/Pahana_Book.png" alt="logo" height="100px" width="100px">
    </div>
    <div class="bill-title">Receipt / Bill</div>
    <div>Date: <%= new java.util.Date() %></div>
    <table class="bill-table">
        <thead>
        <tr>
            <th>Book</th>
            <th>Qty</th>
            <th>Price</th>
            <th>Subtotal</th>
        </tr>
        </thead>
        <tbody>
        <% if (cartItems != null && !cartItems.isEmpty()) {
            for (CartItem item : cartItems) { %>
        <tr>
            <td><%= item.getBookTitle() %></td>
            <td><%= item.getQuantity() %></td>
            <td><%= String.format("%.2f", item.getPrice()) %></td>
            <td><%= String.format("%.2f", item.getSubTotal()) %></td>
        </tr>
        <%  }
        } else { %>
        <tr>
            <td colspan="4" style="text-align:center;">No items in the cart</td>
        </tr>
        <% } %>
        </tbody>
        <tfoot>
        <tr class="bill-total-row">
            <td colspan="3">Total</td>
            <td><%= String.format("%.2f", total) %></td>
        </tr>
        </tfoot>
    </table>
    <button class="print-btn" onclick="window.print();">Print</button>
</div>
</body>
</html>
