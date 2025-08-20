package servlets;

import utils.DBConnection;
import utils.PasswordUtil;

import javax.servlet.ServletException;

import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;


public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM users WHERE username = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String dbPassword = rs.getString("password");
                String dbRole = rs.getString("role");

                // Verify password
                if (PasswordUtil.verifyPassword(password, dbPassword)) {
                    HttpSession session = request.getSession();
                    session.setAttribute("userId", rs.getInt("id"));
                    session.setAttribute("username", username);
                    session.setAttribute("role", dbRole);

                    if ("admin".equals(dbRole)) {
                        response.sendRedirect("AdminDashboardServlet");
                    } else {
                        response.sendRedirect("UserDashboardServlet");
                    }
                    return;
                }
            }
            request.setAttribute("error", "Invalid username or password!");
            request.getRequestDispatcher("Login.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        response.sendRedirect("Login.jsp");
    }
}
