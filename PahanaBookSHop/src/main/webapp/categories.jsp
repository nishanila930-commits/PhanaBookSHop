<%@ page import="beans.Category" %>
<%@ page import="java.util.List" %><%--
    Document   : categories
    Created on : Jul 27, 2025, 10:20:43 AM
    Author     : Nichalas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Categories - Pahana Edu Bookshop</title>
    <link rel="stylesheet" type="text/css" href="CSS/style.css">
    <style>

        /* --- GLOBAL STYLES --- */
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f8f6fc;
            min-height: 100vh;
            color: #444;
            max-width: 100%;
            overflow-x: hidden;
        }

        .btn-group {
            display: flex;          /* side by side */
            gap: 8px;               /* space between buttons */
            justify-content: flex-start; /* align left */
            align-items: center;
        }

        a { text-decoration: none; }

        /* --- SIDEBAR & DASHBOARD --- */
        body.dashboard-bg { background: #f8f6fc; }
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            width: 220px;
            height: 100%;
            background: linear-gradient(180deg, #6e39a7 80%, #8d53db 100%);
            color: #fff;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding-top: 24px;
            box-shadow: 0 0 30px rgba(110,57,167,0.15);
            z-index: 100;
        }
        .sidebar-logo-placeholder {
            width: 72px;
            height: 36px;
            background: rgba(255, 255, 255, 0.2);
            border: 2px dashed rgba(255, 255, 255, 0.4);
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 0.8rem;
            color: #fff;
            margin-bottom: 20px;
        }
        .sidebar h2 { font-size: 1.4rem; margin-bottom: 28px; }
        .sidebar ul { list-style: none; padding: 0; width: 100%; }
        .sidebar ul li { width: 100%; }
        .sidebar ul li a {
            display: block;
            color: #fff;
            text-decoration: none;
            padding: 13px 32px;
            font-size: 1rem;
            transition: background 0.15s;
        }
        .sidebar ul li a:hover, .sidebar ul li a.active {
            background: #4b246e;
            border-radius: 8px 0 0 8px;
        }
        .dashboard-content {
            margin-left: 240px;
            padding: 40px 32px;
        }
        .dashboard-content h2 {
            color: #6e39a7;
            margin-bottom: 28px;
        }

        /* --- TABLES --- */
        .styled-table {
            width: 100%;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 14px rgba(110,57,167,0.06);
            border-collapse: collapse;
            margin-bottom: 18px;
            font-size: 1rem;
        }
        .styled-table thead tr {
            background: linear-gradient(90deg, #6e39a7 70%, #8d53db 100%);
            color: #fff;
        }
        .styled-table th, .styled-table td {
            padding: 12px 10px;
            border-bottom: 1px solid #f0e6fc;
            text-align: left;
        }
        .styled-table tbody tr:hover { background: #f6f0fd; }
        .styled-table th { font-weight: 700; }
        .styled-table button, .styled-table input[type="number"] {
            padding: 5px 10px;
            border-radius: 6px;
            border: 1px solid #e0d1fc;
            margin: 0 3px;
        }

        /* --- FLOATING ADD BUTTON --- */
        .floating-add-btn {
            position: fixed;
            bottom: 30px;
            right: 30px;
            background: #6e39a7;
            color: white;
            border: none;
            border-radius: 50px;
            padding: 15px 25px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(0, 123, 255, 0.3);
            transitionionat: all 0.3s ease;
            z-index: 1000;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .floating-add-btn:hover {
            background: #6e39a7;
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 123, 255, 0.4);
        }
        .floating-add-btn span {
            font-size: 20px;
            font-weight: bold;
        }

        /* --- MODALS --- */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 2000;
        }
        .modal-content {
            background: white;
            border-radius: 12px;
            width: 90%;
            max-width: 500px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            animation: modalSlideIn 0.3s ease;
        }
        @keyframes modalSlideIn {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 25px;
            border-bottom: 1px solid #eee;
        }
        .modal-header h3 {
            margin: 0;
            color: #333;
            font-size: 24px;
        }
        .close-btn {
            background: none;
            border: none;
            font-size: 28px;
            cursor: pointer;
            color: #999;
            padding: 0;
            width: 30px;
            height: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .close-btn:hover {
            color: #333;
        }
        .add-book-form {
            padding: 25px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
            transition: border-color 0.3s ease;
        }
        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #6e39a7;
        }
        .form-actions {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
        }
        .cancel-btn,
        .submit-btn {
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .cancel-btn {
            background: #6c757d;
            color: white;
        }
        .cancel-btn:hover {
            background: #545b62;
        }
        .submit-btn {
            background: #6e39a7;
            color: white;
        }
        .submit-btn:hover {
            background: #581f95;
        }

        /* --- BOOK IMAGE --- */
        .book-image { width: 60px; height: 80px; object-fit: cover; }

        /* --- RESPONSIVE STYLES --- */
        @media (max-width: 900px) {
            .dashboard-content { padding: 22px 7vw; }
        }
        @media (max-width: 800px) {
            .styled-table thead { display: none; }
            .styled-table tr { display: block; margin-bottom: 18px; }
            .styled-table td {
                display: block;
                padding: 9px 10px;
                text-align: right;
                position: relative;
            }
            .styled-table td::before {
                content: attr(data-label);
                position: absolute;
                left: 10px;
                top: 9px;
                color: #8d53db;
                font-weight: 700;
                text-align: left;
            }
        }
        @media (max-width: 768px) {
            .floating-add-btn {
                bottom: 20px;
                right: 20px;
                padding: 12px 20px;
                font-size: 14px;
            }
            .modal-content {
                width: 95%;
                margin: 10px;
            }
            .form-actions {
                flex-direction: column;
            }
            .cancel-btn,
            .submit-btn {
                width: 100%;
            }
        }
        @media (max-width: 700px) {
            .dashboard-content { margin-left: 0; padding: 16px 2vw; }
            .sidebar {
                width: 100vw;
                height: auto;
                position: relative;
                flex-direction: row;
                justify-content: flex-start;
                padding: 12px 0;
                box-shadow: none;
                border-radius: 0 0 18px 18px;
            }
            .sidebar-logo-placeholder { margin-bottom: 0; margin-right: 14px; }
            .sidebar h2 { margin-bottom: 0; font-size: 1rem; }
            .sidebar ul { display: flex; flex-direction: row; width: auto; }
            .sidebar ul li { width: auto; }
            .sidebar ul li a {
                padding: 10px 14px;
                font-size: 0.98rem;
                border-radius: 9px;
            }
        }

        .category-card {
            display: inline-flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            margin: 10px;
            width: 140px;
            box-shadow: 0 2px 12px rgba(110,57,167,0.1);
            cursor: pointer;
            transition: transform 0.2s ease;
        }
        .category-card:hover { transform: translateY(-3px); }
        .category-icon {
            font-size: 40px;
            margin-bottom: 10px;
        }
    </style>
</head>
<body class="dashboard-bg">
<div class="sidebar">
    <div class="sidebar-logo-placeholder">
        <img src="CSS/Pahana_Book.png" alt="logo" height="100px" width="100px">
    </div>
    <h2>Pahana Edu</h2>
    <ul>
        <% if ("admin".equals(session.getAttribute("role"))) { %>
        <li><a href="${pageContext.request.contextPath}/AdminDashboardServlet">Dashboard</a></li>
        <% } else { %>
        <li><a href="${pageContext.request.contextPath}/UserDashboardServlet">Home</a></li>
        <% } %>
        <li><a href="${pageContext.request.contextPath}/CategoryServlet" class="active">Categories</a></li>
        <li><a href="${pageContext.request.contextPath}/BookServlet/">Books</a></li>
        <% if ("user".equals(session.getAttribute("role"))) { %>
        <li><a href="${pageContext.request.contextPath}/CartServlet">Cart</a></li>
        <% } else { %>
        <li><a href="${pageContext.request.contextPath}/UserServlet">Users</a></li>
        <% } %>
        <li><a href="${pageContext.request.contextPath}/LogoutServlet">Logout</a></li>
    </ul>
</div>

<div class="dashboard-content">
    <h2>Book Categories</h2>
    <div class="category-list">
        <!-- Loop categories dynamically -->
        <%
            List<Category> categories = (List<Category>) request.getAttribute("categoryList");
            if (categories != null) {
                for (Category cat : categories) {
        %>
        <% if ("user".equals(session.getAttribute("role"))) { %>
        <div class="category-card" onclick="window.location.href='<%= request.getContextPath() %>/BookServlet/show?id=<%= cat.getId() %>'">
            <% } else { %>
            <div class="category-card">
                <% } %>

            <div class="category-icon">
                <img src="<%= request.getContextPath() + "/" + cat.getImage() %>"
                     alt="Category Image"
                     style="width:60px; height:60px; object-fit:cover; border-radius:50%;">
            </div>
            <span><%= cat.getName() %></span>

            <!-- Buttons row -->
            <% if ("admin".equals(session.getAttribute("role"))) { %>
            <div style="margin-top:10px; display:flex; gap:8px; flex-wrap:wrap; justify-content:center;">
                <!-- Button Wrapper -->
                <div class="btn-group">
                    <!-- Edit Button -->
                    <button type="button" class="submit-btn"
                            onclick="openEditCategoryModal('<%=cat.getId()%>', '<%=cat.getName()%>')">
                        Edit
                    </button>

                    <form action="<%= request.getContextPath() %>/CategoryServlet/delete" method="post"
                          onsubmit="return confirm('Are you sure you want to delete this category?');">
                        <input type="hidden" name="id" value="<%= cat.getId() %>">
                        <button type="submit" class="cancel-btn">Delete</button>
                    </form>


                </div>
            </div>
            <% } %>

        </div>

        <%      }
        }
        %>
    </div>
</div>

<% if ("admin".equals(session.getAttribute("role"))) { %>
<!-- Floating Add Category Button -->
<button id="addCategoryBtn" class="floating-add-btn" onclick="openAddCategoryModal()">
    <span>+</span> Add Category
</button>

<!-- Add Category Modal -->
<div id="addCategoryModal" class="modal-overlay" style="display:none;">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Add New Category</h3>
            <button class="close-btn" onclick="closeAddCategoryModal()">&times;</button>
        </div>
        <form action="<%= request.getContextPath() %>/CategoryServlet/add" method="post" enctype="multipart/form-data" class="add-book-form">
            <div class="form-group"><label>Category Name:</label><input type="text" name="name" required></div>
            <div class="form-group"><label>Category Image:</label><input type="file" name="image" accept="image/*"></div>
            <div class="form-actions">
                <button type="button" class="cancel-btn" onclick="closeAddCategoryModal()">Cancel</button>
                <button type="submit" class="submit-btn">Add Category</button>
            </div>
        </form>
    </div>
</div>

<!-- Edit Category Modal -->
<div id="editCategoryModal" class="modal-overlay" style="display:none;">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Edit Category</h3>
            <button class="close-btn" onclick="closeEditCategoryModal()">&times;</button>
        </div>
        <form id="editCategoryForm" method="post" enctype="multipart/form-data" class="add-book-form">
            <input type="hidden" id="editCategoryId" name="id">
            <div class="form-group"><label>Category Name:</label><input type="text" id="editCategoryName" name="name" required></div>
            <div class="form-group"><label>Category Image:</label><input type="file" name="image" accept="image/*"></div>
            <div class="form-actions">
                <button type="button" class="cancel-btn" onclick="closeEditCategoryModal()">Cancel</button>
                <button type="submit" class="submit-btn">Update Category</button>

            </div>
        </form>
    </div>
</div>
<% } %>

<script>
    function openAddCategoryModal() {
        document.getElementById('addCategoryModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
    function closeAddCategoryModal() {
        document.getElementById('addCategoryModal').style.display = 'none';
        document.body.style.overflow = 'auto';
        document.querySelector('#addCategoryModal form').reset();
    }

    function openEditCategoryModal(id, name) {
        document.getElementById('editCategoryModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
        document.getElementById('editCategoryId').value = id;
        document.getElementById('editCategoryName').value = name;
        document.getElementById('editCategoryForm').action = "<%= request.getContextPath() %>/CategoryServlet/update";
    }
    function closeEditCategoryModal() {
        document.getElementById('editCategoryModal').style.display = 'none';
        document.body.style.overflow = 'auto';
        document.getElementById('editCategoryForm').reset();
    }
</script>
</body>
</html>
