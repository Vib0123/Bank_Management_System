package bank.Model;

import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.transaction.annotation.Transactional;

public class BalanceDao {

	private JdbcTemplate jdbctemplate;

	
	
	
	
public BalanceDao(JdbcTemplate jdbctemplate) {
		super();
		this.jdbctemplate = jdbctemplate;
	}
//	Withdrow Money
	 public int withdrow(String Account,double balance) {
		 String xquery="update BalanceAccount set balance=balance-? where AccountNo=? and balance>=?";
		 
		 int result=this.jdbctemplate.update(xquery,balance,Account,balance);
		return result;
	 }
//	Deposite Money
	 public int Deposite(String Account,double balance) {
		 String query="update  BalanceAccount set balance=balance+? where AccountNo=?";
		 int update=this.jdbctemplate.update(query,balance,Account);
		return update;
	 	}
//	 show Balance
	 public double showBalance(String AccountNo) {
		 String sql="Select balance from BalanceAccount where AccountNo=?";
//		 pass AccountNo as an int (it will be autoboxed to integer)
		 return jdbctemplate.queryForObject(sql, new Object[]{AccountNo}, double.class);
	 }
//		 // Transfer Money with Transaction Management
	    @Transactional
	    public int transfer(String senderAccount, double balance,String recipientAccount) {
	        try {
	            // Check if sender has enough balance
	            String checkBalanceQuery = "SELECT balance FROM BalanceAccount WHERE AccountNo = ?";
	            Double currentBalance = jdbctemplate.queryForObject(checkBalanceQuery, Double.class, senderAccount);

	            if (currentBalance == null || currentBalance < balance) {
	                return 0; // Insufficient balance
	            }

	            // Deduct money from sender
	            String withdrawQuery = "UPDATE BalanceAccount SET balance = balance - ? WHERE AccountNo = ?";
	            int withdrawResult = jdbctemplate.update(withdrawQuery, balance, senderAccount);

	            if (withdrawResult > 0) {
	                // Add money to recipient
	                String depositQuery = "UPDATE BalanceAccount SET balance = balance + ? WHERE AccountNo = ?";
	                int depositResult = jdbctemplate.update(depositQuery, balance, recipientAccount);

	                if (depositResult > 0) {
	                    // Insert transaction record
	                    String transactionQuery = "INSERT INTO TransactionHistory (SenderAccount, ReceiverAccount, Amount, TransactionDateTime) VALUES (?, ?, ?, NOW())";
	                    jdbctemplate.update(transactionQuery, senderAccount, recipientAccount, balance);
	                    return 1; // Success
	                }
	            }
	        } catch (DataAccessException e) {
	            System.out.println("Error in Transfer: " + e.getMessage());
	        }
	        return 0; // Transaction failed
	    }
	
	
	
	
	
	
	
}
