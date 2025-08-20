package servlets;

import beans.CartItem;
import utils.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BillServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("bill.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get arrays from form (array-style names)
        String[] ids = request.getParameterValues("id[]");
        String[] books = request.getParameterValues("book[]");
        String[] quantities = request.getParameterValues("quantity[]");
        String[] prices = request.getParameterValues("price[]");
        String[] subtotals = request.getParameterValues("subtotal[]");
        String totalStr = request.getParameter("total");

        List<CartItem> cartItems = new ArrayList<>();
        double total = 0;

        if (ids != null && books != null && quantities != null && prices != null && subtotals != null) {
            try (Connection con = DBConnection.getConnection()) {

                for (int i = 0; i < ids.length; i++) {
                    CartItem item = new CartItem();
                    item.setId(Integer.parseInt(ids[i])); // set the correct cart ID
                    item.setBookTitle(books[i]);
                    item.setQuantity(Integer.parseInt(quantities[i]));
                    item.setPrice(Double.parseDouble(prices[i]));
                    item.setSubTotal(Double.parseDouble(subtotals[i]));
                    cartItems.add(item);


                    String sql = "UPDATE books SET stock = stock - ? WHERE title = ? AND stock >= ?";
                    try (PreparedStatement ps = con.prepareStatement(sql)) {
                        ps.setInt(1, item.getQuantity());
                        ps.setString(2, item.getBookTitle());
                        ps.setInt(3, item.getQuantity());
                        int rows = ps.executeUpdate();

                        if (rows == 0) {
                            throw new SQLException("Not enough stock for book: " + item.getBookTitle());
                        }
                    }


                    String sql1 = "UPDATE cart SET buying_status = 'purchased' WHERE id = ?";
                    try (PreparedStatement ps = con.prepareStatement(sql1)) {
                        ps.setInt(1, item.getId());
                        int rows = ps.executeUpdate();
                        if (rows > 0) {
                            System.out.println("Cart item updated successfully!");
                        } else {
                            System.out.println("No cart item updated!");
                        }
                    }

                    total += item.getSubTotal();
                }

            } catch (SQLException e) {
                e.printStackTrace();
                throw new ServletException("Database error while processing bill", e);
            }
        }

        // Use total passed from form if available
        if (totalStr != null && !totalStr.isEmpty()) {
            total = Double.parseDouble(totalStr);
        }

        // Forward data to bill.jsp
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("total", total);

        // Clear session cart if used
        request.getSession().removeAttribute("cartItems");

        request.getRequestDispatcher("bill.jsp").forward(request, response);
    }
}
