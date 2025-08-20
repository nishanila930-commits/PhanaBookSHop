package servlets;

import beans.CartItem;
import utils.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import static utils.DBConnection.getConnection;


public class CartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<CartItem> cartItems = getCartItems(request);
        request.setAttribute("cartItems", cartItems);
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getPathInfo();

        // REMOVE ITEM
        if ("/remove".equals(path)) {
            int id = Integer.parseInt(request.getParameter("removeBookId"));
            try (Connection con = getConnection()) {
                PreparedStatement psDelete = con.prepareStatement("DELETE FROM cart WHERE id=?");
                psDelete.setInt(1, id);
                psDelete.executeUpdate();
            } catch (SQLException e) {
                throw new ServletException(e);
            }
            response.sendRedirect(request.getContextPath() + "/CartServlet");
            return;
        }

        // ADD ITEM
        String bookIdStr = request.getParameter("bookId");
        String quantityStr = request.getParameter("quantity");
        String userIdStr = request.getSession().getAttribute("userId").toString();

        if (bookIdStr == null || quantityStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing bookId or quantity");
            return;
        }

        int userId = Integer.parseInt(userIdStr);
        int bookId = Integer.parseInt(bookIdStr);
        int quantity = Integer.parseInt(quantityStr);

        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO cart (user_id, book_id, quantity) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setInt(2, bookId);
            ps.setInt(3, quantity);

            ps.executeUpdate();

            List<CartItem> cartItems = getCartItems(request);
            request.setAttribute("cartItems", cartItems);
            request.getRequestDispatcher("cart.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Database error while adding to cart", e);
        }
    }


    private List<CartItem> getCartItems(HttpServletRequest request) throws ServletException {
        List<CartItem> cartItems = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            // Get user ID from session
            String userIdStr = request.getSession().getAttribute("userId").toString();
            int userId = Integer.parseInt(userIdStr);

            // Prepare SQL query
            String sql = "SELECT c.id, b.title, c.quantity, b.price, c.buying_status " +
                    "FROM cart c JOIN books b ON c.book_id = b.id WHERE c.user_id = ?;";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            // Execute query
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String bookTitle = rs.getString("title");
                double price = rs.getDouble("price");
                int quantity = rs.getInt("quantity");
                String status = rs.getString("buying_status");
                double subTotal = price * quantity;

                cartItems.add(new CartItem(id, bookTitle, price, quantity, status, subTotal));
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Database error while fetching cart", e);
        }

        return cartItems;
    }


}
