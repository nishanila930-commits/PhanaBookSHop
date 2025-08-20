package servlets;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class UserDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Later: Add logic to load user's cart and book selection
        request.getRequestDispatcher("userDashboard.jsp").forward(request, response);
    }
}
