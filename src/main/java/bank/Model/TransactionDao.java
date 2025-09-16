package bank.Model;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

public class TransactionDao {
    private JdbcTemplate jdbcTemplate;

    

    public TransactionDao(JdbcTemplate jdbcTemplate) {
		super();
		this.jdbcTemplate = jdbcTemplate;
	}

	// ✅ Save Transaction History
    public int saveTransaction(TransactionHistory transaction) {
        String query = "INSERT INTO TransactionHistory (SenderAccount, ReceiverAccount, Amount) VALUES (?, ?, ?)";
        return jdbcTemplate.update(query, transaction.getSenderAccount(), transaction.getReceiverAccount(), transaction.getAmount());
    }

    // ✅ Get Transactions by Account Number (for both sender and receiver)
    public List<TransactionHistory> getTransactionsByAccountNo(String accountNo) {
        String query = "SELECT TransactionId, SenderAccount, ReceiverAccount, Amount, TransactionDateTime FROM TransactionHistory WHERE SenderAccount = ? OR ReceiverAccount = ? ORDER BY TransactionDateTime DESC";
        return jdbcTemplate.query(query, new TransactionRowMapper(), accountNo, accountNo);
    }


    // ✅ Get All Transactions
    public List<TransactionHistory> getAllTransactions() {
        String query = "SELECT * FROM TransactionHistory ORDER BY TransactionDateTime DESC";
        return jdbcTemplate.query(query, new TransactionRowMapper());
    }

    // ✅ RowMapper for Mapping ResultSet to TransactionHistory Model
    private static class TransactionRowMapper implements RowMapper<TransactionHistory> {
        @Override
        public TransactionHistory mapRow(ResultSet rs, int rowNum) throws SQLException {
            TransactionHistory transaction = new TransactionHistory();
            transaction.setTransactionId(rs.getInt("TransactionId"));
            transaction.setSenderAccount(rs.getString("SenderAccount"));
            transaction.setReceiverAccount(rs.getString("ReceiverAccount"));
            transaction.setAmount(rs.getDouble("Amount"));
            transaction.setTransactionDateTime(rs.getTimestamp("TransactionDateTime").toLocalDateTime());
            return transaction;
        }
    }
}
