package servlets;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import beans.*;
import utils.DBConnection;

import static utils.DBConnection.getConnection;

@MultipartConfig
public class BookServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "Assets";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();

        if (path == null || "/".equals(path)) {
            // List all books
            String query = "SELECT b.id, b.title, b.author, c.category AS category_name, b.price, b.stock, b.image FROM books b JOIN category c ON b.category_id = c.id;";
            try (Connection con = getConnection()) {
                PreparedStatement ps = con.prepareStatement(query);
                ResultSet rs = ps.executeQuery();

                List<Book> bookList = new ArrayList<>();
                while (rs.next()) {
                    Book b = new Book();
                    b.setId(rs.getInt("id"));
                    b.setTitle(rs.getString("title"));
                    b.setAuthor(rs.getString("author"));
                    b.setCategory(rs.getString("category_name"));
                    b.setPrice(rs.getDouble("price"));
                    b.setStock(rs.getInt("stock"));
                    b.setImage(rs.getString("image"));
                    bookList.add(b);
                }

                request.setAttribute("bookList", bookList);
                request.setAttribute("category", getCategory());
                request.getRequestDispatcher("/books.jsp").forward(request, response);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        } else if ("/show".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String query = "SELECT b.id, b.title, b.author, c.category AS category_name, b.price, b.stock, b.image FROM books b JOIN category c ON b.category_id = c.id WHERE category_id = ?;";
            try (Connection con = getConnection()) {
                PreparedStatement ps = con.prepareStatement(query);
                ps.setInt(1, id);
                ResultSet rs = ps.executeQuery();

                List<Book> bookList = new ArrayList<>();
                while (rs.next()) {
                    Book b = new Book();
                    b.setId(rs.getInt("id"));
                    b.setTitle(rs.getString("title"));
                    b.setAuthor(rs.getString("author"));
                    b.setCategory(rs.getString("category_name"));
                    b.setPrice(rs.getDouble("price"));
                    b.setStock(rs.getInt("stock"));
                    b.setImage(rs.getString("image"));
                    bookList.add(b);
                }

                request.setAttribute("bookList", bookList);
                request.setAttribute("category", getCategory());
                request.getRequestDispatcher("/books.jsp").forward(request, response);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        if ("/addbook".equals(path)) {
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String category = request.getParameter("category");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            Part filePart = request.getPart("image");

            String fileName = filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR;

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            filePart.write(uploadPath + File.separator + fileName);
            String relativePath = UPLOAD_DIR + "/" + fileName;

            try (Connection con = getConnection()) {
                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO books(title, author, category_id, price, stock, image) VALUES(?,?,?,?,?,?)"
                );
                ps.setString(1, title);
                ps.setString(2, author);
                ps.setInt(3, Integer.parseInt(category));
                ps.setDouble(4, price);
                ps.setInt(5, stock);
                ps.setString(6, relativePath);
                ps.executeUpdate();
            } catch (SQLException e) {
                throw new ServletException(e);
            }

            response.sendRedirect(request.getContextPath() + "/BookServlet");
        } else if ("/updatebook".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String category = request.getParameter("category");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            Part filePart = request.getPart("image");

            try (Connection con = getConnection()) {
                String sql;

                if (filePart != null && filePart.getSize() > 0) {
                    PreparedStatement psSelect = con.prepareStatement("SELECT image FROM books WHERE id=?");
                    psSelect.setInt(1, id);
                    ResultSet rs = psSelect.executeQuery();
                    if (rs.next()) {
                        String oldImage = rs.getString("image");
                        if (oldImage != null) {
                            File oldFile = new File(getServletContext().getRealPath("/") + oldImage);
                            if (oldFile.exists()) oldFile.delete();
                        }
                    }

                    String fileName = filePart.getSubmittedFileName();
                    String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR;
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdir();
                    filePart.write(uploadPath + File.separator + fileName);
                    String relativePath = UPLOAD_DIR + "/" + fileName;

                    sql = "UPDATE books SET title=?, author=?, category_id=?, price=?, stock=?, image=? WHERE id=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, title);
                    ps.setString(2, author);
                    ps.setInt(3, Integer.parseInt(category));
                    ps.setDouble(4, price);
                    ps.setInt(5, stock);
                    ps.setString(6, relativePath);
                    ps.setInt(7, id);
                    ps.executeUpdate();
                } else {
                    sql = "UPDATE books SET title=?, author=?, category_id=?, price=?, stock=? WHERE id=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, title);
                    ps.setString(2, author);
                    ps.setInt(3, Integer.parseInt(category));
                    ps.setDouble(4, price);
                    ps.setInt(5, stock);
                    ps.setInt(6, id);
                    ps.executeUpdate();
                }
            } catch (SQLException e) {
                throw new ServletException(e);
            }
            response.sendRedirect(request.getContextPath() + "/BookServlet");
        }
        else if ("/delete".equals(path) && "delete".equals(request.getParameter("_method"))) {
            int id = Integer.parseInt(request.getParameter("id"));
            try (Connection con = getConnection()) {
                PreparedStatement psSelect = con.prepareStatement("SELECT image FROM books WHERE id=?");
                psSelect.setInt(1, id);
                ResultSet rs = psSelect.executeQuery();
                String imagePath = null;
                if (rs.next()) {
                    imagePath = rs.getString("image");
                }

                if (imagePath != null) {
                    File file = new File(getServletContext().getRealPath("/") + imagePath);
                    if (file.exists()) file.delete();
                }

                PreparedStatement psDelete = con.prepareStatement("DELETE FROM books WHERE id=?");
                psDelete.setInt(1, id);
                psDelete.executeUpdate();

            } catch (SQLException e) {
                throw new ServletException(e);
            }
            response.sendRedirect(request.getContextPath() + "/BookServlet/");
        }
    }

    private List<Category> getCategory() {
        List<Category> categories = new ArrayList<>();
        String query = "SELECT id, category, image FROM category";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Category category = new Category();
                category.setId(rs.getInt("id"));
                category.setName(rs.getString("category"));
                category.setImage(rs.getString("image"));
                categories.add(category);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return categories;
    }
}