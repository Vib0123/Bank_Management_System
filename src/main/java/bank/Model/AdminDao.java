package bank.Model;

import java.util.List;
import java.util.Optional;
import org.springframework.jdbc.core.JdbcTemplate;
import java.sql.ResultSet;
import java.sql.SQLException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.RowMapper;

import jakarta.servlet.http.HttpSession;

import org.springframework.dao.EmptyResultDataAccessException;

public class AdminDao {
    private JdbcTemplate jdbcTemplate;

    public AdminDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // ✅ Register Admin
    public int registerAdmin(AdminModel admin) {
        String query = "INSERT INTO Admin (name, username, password) VALUES (?, ?, ?)";
        return jdbcTemplate.update(query, admin.getName(), admin.getUsername(), admin.getPassword());
    }

    // ✅ Update Admin Details
    public int updateAdmin(AdminModel admin) {
        String query = "UPDATE Admin SET name=?, password=? WHERE username=?";
        return jdbcTemplate.update(query, admin.getName(), admin.getPassword(), admin.getUsername());
    }

    // ✅ Delete Admin
    public int deleteAdmin(String username) {
        String query = "DELETE FROM Admin WHERE username=?";
        return jdbcTemplate.update(query, username);
    }

    // ✅ Get Admin by Username
    public Optional<AdminModel> getAdminByUsername(String username) {
        String query = "SELECT * FROM Admin WHERE username=?";
        List<AdminModel> admins = jdbcTemplate.query(query, new BeanPropertyRowMapper<>(AdminModel.class), username);
        return admins.stream().findFirst();
    }

    // ✅ Get All Admins List
    public List<AdminModel> getAllAdmins() {
        String query = "SELECT * FROM Admin";
        return jdbcTemplate.query(query, new BeanPropertyRowMapper<>(AdminModel.class));
    }

    public Optional<AdminModel> loginAdmin(String username, String password, HttpSession session) {
        String query = "SELECT Id, Name, Username, Password FROM Admin WHERE username=? AND password=?";
        try {
            List<AdminModel> admins = jdbcTemplate.query(query, new BeanPropertyRowMapper<>(AdminModel.class), username, password);
            if (!admins.isEmpty()) {
                AdminModel admin = admins.get(0);

                // Store in session
                session.setAttribute("adminId", admin.getId());
                session.setAttribute("adminName", admin.getName());
                session.setAttribute("adminUsername", admin.getUsername());
                session.setAttribute("adminPassword", admin.getPassword()); // Optional, for security reasons
                
                return Optional.of(admin);
            }
        } catch (EmptyResultDataAccessException e) {
            return Optional.empty();
        }
        return Optional.empty();
    }


}
