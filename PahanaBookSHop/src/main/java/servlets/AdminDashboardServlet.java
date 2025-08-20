package servlets;

import utils.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;


public class AdminDashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int books = getBookCount();
        int categories = getCategoryCount();
        int sales = getTotalSales();
        String book = getbook();

        request.setAttribute("bookCount", books);
        request.setAttribute("categoryCount", categories);
        request.setAttribute("sales", sales);
        request.setAttribute("booksale", book);

        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);

    }

    private int getBookCount() {
        String query = "SELECT COUNT(*) AS total FROM books";
        int count = 0;

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            if (rs.next()) {
                count = rs.getInt("total");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return count;
    }

    private int getCategoryCount() {
        String query = "SELECT COUNT(*) AS total FROM category;";
        int count = 0;

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            if (rs.next()) {
                count = rs.getInt("total");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return count;
    }

    private int getTotalSales() {
        String query = "SELECT Count(buying_status) as Total FROM cart where buying_status = 'purchased';";
        int count = 0;

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            if (rs.next()) {
                count = rs.getInt("Total");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return count;
    }

    private String getbook() {
        String query = "SELECT b.title, COUNT(*) AS total_sold FROM cart c JOIN books b ON c.book_id = b.id WHERE c.buying_status = 'purchased' GROUP BY b.id, b.title ORDER BY total_sold DESC LIMIT 1;";
        String name = null;

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            if (rs.next()) {
                name = rs.getString("title");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return name;
    }


}
