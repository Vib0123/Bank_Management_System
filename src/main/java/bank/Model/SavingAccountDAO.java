package bank.Model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

public class SavingAccountDAO {
    private JdbcTemplate jdbcTemplate;
    
    public SavingAccountDAO(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public String insertSavingAccount(SavingAccount account) {
        // Manually generate AccountNo (only if the trigger is not working)
        Integer nextId = jdbcTemplate.queryForObject("SELECT IFNULL(MAX(Id), 0) + 1 FROM SavingAccount", Integer.class);
        String generatedAccountNo = String.format("SBP%04d", nextId); // e.g., SBP0025
        account.setAccountNo(generatedAccountNo); // Set AccountNo before insert
        
        String sql = "INSERT INTO SavingAccount (AccountNo, Name, Date_of_Birth, Email, Address, Aadhar_No, Pan_No, Username, Password, PhoneNo) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        jdbcTemplate.update(sql, generatedAccountNo, account.getName(), account.getDateOfBirth(), account.getEmail(), 
                account.getAddress(), account.getAadharNo(), account.getPanNo(), account.getUsername(), 
                account.getPassword(), account.getPhoneNo());
        
        return generatedAccountNo;
    }


    // Update Saving Account
    public boolean updateSavingAccount(SavingAccount account) {
        String sql = "UPDATE SavingAccount SET Name=?, Date_of_Birth=?, Email=?, Address=?, Aadhar_No=?, Pan_No=?, Username=?, Password=?, PhoneNo=? WHERE AccountNo=?";
        int rowsAffected = jdbcTemplate.update(sql, account.getName(), account.getDateOfBirth(), account.getEmail(), 
                account.getAddress(), account.getAadharNo(), account.getPanNo(), account.getUsername(), 
                account.getPassword(), account.getPhoneNo(), account.getAccountNo());
        return rowsAffected > 0;
    }

    // Delete Saving Account
    public boolean deleteSavingAccount(String accountNo) {
        String sql = "DELETE FROM SavingAccount WHERE AccountNo=?";
        int rowsAffected = jdbcTemplate.update(sql, accountNo);
        return rowsAffected > 0;
    }
    public SavingAccount authenticateUser(String username, String password) {
        String sql = "SELECT * FROM SavingAccount WHERE Username = ? AND Password = ?";
        List<SavingAccount> users = jdbcTemplate.query(sql, new RowMapper<SavingAccount>() {
            @Override
            public SavingAccount mapRow(ResultSet rs, int rowNum) throws SQLException {
                return new SavingAccount(
                    rs.getInt("Id"),
                    rs.getString("AccountNo"),
                    rs.getString("Name"),
                    rs.getDate("Date_of_Birth"),
                    rs.getString("Email"),
                    rs.getString("Address"),
                    rs.getString("Aadhar_No"),
                    rs.getString("Pan_No"),
                    rs.getString("Username"),
                    rs.getString("Password"),
                    rs.getString("PhoneNo")
                );
            }
        }, username, password);

        return users.isEmpty() ? null : users.get(0); // Return user if found, else null
    }


    // Get All Saving Accounts
    public List<SavingAccount> getAllSavingAccounts() {
        String sql = "SELECT * FROM SavingAccount";
        return jdbcTemplate.query(sql, new RowMapper<SavingAccount>() {
            @Override
            public SavingAccount mapRow(ResultSet rs, int rowNum) throws SQLException {
                return new SavingAccount(
                    rs.getInt("Id"),
                    rs.getString("AccountNo"),
                    rs.getString("Name"),
                    rs.getDate("Date_of_Birth"),
                    rs.getString("Email"),
                    rs.getString("Address"),
                    rs.getString("Aadhar_No"),
                    rs.getString("Pan_No"),
                    rs.getString("Username"),
                    rs.getString("Password"),
                    rs.getString("PhoneNo")
                );
            }
        });
    }
}
