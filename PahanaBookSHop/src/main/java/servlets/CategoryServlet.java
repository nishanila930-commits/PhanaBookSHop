package servlets;


import beans.Book;
import beans.Category;
import utils.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import static utils.DBConnection.getConnection;

@MultipartConfig
public class CategoryServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "images";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();

        if (path == null || "/".equals(path)) {
            String query = "SELECT * FROM category;";
            try (Connection con = getConnection()) {
                PreparedStatement ps = con.prepareStatement(query);
                ResultSet rs = ps.executeQuery();

                List<Category> categoryList = new ArrayList<>();
                while (rs.next()) {
                    Category b = new Category();
                    b.setId(rs.getInt("id"));
                    b.setName(rs.getString("category"));
                    b.setImage(rs.getString("image"));
                    categoryList.add(b);
                }

                request.setAttribute("categoryList", categoryList);
                request.getRequestDispatcher("categories.jsp").forward(request, response);
            }
            catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();

        if ("/add".equals(path)) {
            String category = request.getParameter("name");
            Part filePart = request.getPart("image");

            String fileName = filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("/") + UPLOAD_DIR;

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            filePart.write(uploadPath + File.separator + fileName);
            String relativePath = UPLOAD_DIR + "/" + fileName;

            try (Connection con = getConnection()) {
                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO category(category,image) VALUES(?,?)"
                );
                ps.setString(1, category);
                ps.setString(2, relativePath);
                ps.executeUpdate();
            } catch (SQLException e) {
                throw new ServletException(e);
            }
            response.sendRedirect(request.getContextPath() + "/CategoryServlet");
        }
        else if ("/update".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String category = request.getParameter("name");
            Part filePart = request.getPart("image");

            try (Connection con = getConnection()) {
                String sql;

                if (filePart != null && filePart.getSize() > 0) {
                    PreparedStatement psSelect = con.prepareStatement("SELECT image FROM category WHERE id=?");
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

                    sql = "UPDATE category SET category=?, image=? WHERE id=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, category);
                    ps.setString(2, relativePath);
                    ps.setInt(3, id);
                    ps.executeUpdate();
                }
                else {
                    sql = "UPDATE category SET category=? WHERE id=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, category);
                    ps.setInt(2, id);
                    ps.executeUpdate();
                }
            } catch (SQLException e) {
                throw new ServletException(e);
            }
            response.sendRedirect(request.getContextPath() + "/CategoryServlet");
        }
        else if ("/delete".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            try (Connection con = getConnection()) {

                String imagePath = null;
                try (PreparedStatement psSelect = con.prepareStatement("SELECT image FROM category WHERE id=?")) {
                    psSelect.setInt(1, id);
                    try (ResultSet rs = psSelect.executeQuery()) {
                        if (rs.next()) {
                            imagePath = rs.getString("image");
                        }
                    }
                }


                if (imagePath != null && !imagePath.isEmpty()) {
                    File file = new File(getServletContext().getRealPath("/") + imagePath);
                    if (file.exists() && file.isFile()) {
                        file.delete();
                    }
                }

                // Delete book from DB
                try (PreparedStatement psDelete = con.prepareStatement("DELETE FROM category WHERE id=?")) {
                    psDelete.setInt(1, id);
                    psDelete.executeUpdate();
                }

            } catch (SQLException e) {
                throw new ServletException("Error while deleting book", e);
            }

            response.sendRedirect(request.getContextPath() + "/CategoryServlet");
        }


    }


}
