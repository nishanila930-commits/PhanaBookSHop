package utils;

import utils.DBConnection;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

@WebListener
public class DBInitializer implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            Connection con = DBConnection.getConnection();
            Statement stmt = con.createStatement();

            String sql = "CREATE TABLE IF NOT EXISTS users (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY," +
                    "username VARCHAR(50) NOT NULL UNIQUE," +
                    "password VARCHAR(256) NOT NULL," +
                    "role VARCHAR(20) NOT NULL DEFAULT 'user'" +
                    ")";

            String sql1 = "CREATE TABLE IF NOT EXISTS books (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "title VARCHAR(255), " +
                    "author VARCHAR(255), " +
                    "category_id INT, " +
                    "price DECIMAL(10,2), " +
                    "stock INT, " +
                    "image VARCHAR(255), " +
                    "FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE CASCADE" +
                    ");";

            String sql3 = "CREATE TABLE IF NOT EXISTS category (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY," +
                    "category VARCHAR(100)," +
                    "image VARCHAR(255)" +
                    ");";

            String sql4 = "CREATE TABLE IF NOT EXISTS cart (" +
                    "id INT AUTO_INCREMENT PRIMARY KEY, " +
                    "user_id INT NOT NULL, " +
                    "book_id INT NOT NULL, " +
                    "quantity INT DEFAULT 1, " +
                    "buying_status ENUM('pending', 'purchased') DEFAULT 'pending', " +
                    "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE, " +
                    "FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE" +
                    ");";

            stmt.executeUpdate(sql);
            stmt.executeUpdate(sql3);
            stmt.executeUpdate(sql1);
            stmt.executeUpdate(sql4);

            System.out.println("All table ensured.");

            String checkUserSql = "SELECT COUNT(*) FROM users";
            try (PreparedStatement ps = con.prepareStatement(checkUserSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next() && rs.getInt(1) == 0) {
                    String insertUserSql = "INSERT INTO users (username, password, role) VALUES (?, ?, ?)";
                    try (PreparedStatement insertPs = con.prepareStatement(insertUserSql)) {
                        insertPs.setString(1, "admin");
                        insertPs.setString(2, PasswordUtil.hashPassword("admin"));
                        insertPs.setString(3, "admin");
                        insertPs.executeUpdate();
                        System.out.println("Default admin user inserted.");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Nothing to clean up
    }
}
