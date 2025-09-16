package bank.Controllers;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import jakarta.servlet.http.HttpSession;
import bank.Model.BalanceDao;
import bank.Model.TransactionDao;
import bank.Model.TransactionHistory;

@Controller
public class TransferController {

    private BalanceDao balanceDao;
    private TransactionDao td;

    

    public TransferController(BalanceDao balanceDao, TransactionDao td) {
		super();
		this.balanceDao = balanceDao;
		this.td = td;
	}
	@PostMapping("/transfer")
    public String transferMoney(
            @RequestParam("sender-account") String senderAccount,
            @RequestParam("recipient-account") String recipientAccount,
            @RequestParam("amount") double amount,
            Model model,
            HttpSession session) {

        // Check session
        if (session.getAttribute("accountNo") == null) {
            model.addAttribute("error", "Session expired. Please log in again.");
            return "login";
        }

        // Ensure sender and recipient are different
        if (senderAccount == recipientAccount) {
            model.addAttribute("error", "Sender and recipient account cannot be the same.");
            return "transfer";
        }

        // Validate amount
        if (amount <= 0) {
            model.addAttribute("error", "Invalid amount. Enter a positive value.");
            return "transfer";
        }

        // Attempt the transfer
        int result = balanceDao.transfer(senderAccount, amount, recipientAccount);
        if (result > 0) {
            model.addAttribute("success", "Transfer successful!");
        } else {
            model.addAttribute("error", "Transaction failed! Insufficient balance or invalid recipient.");
        }

        return "transfer";
    }
    @RequestMapping("/history")
    public String History() {
    	return "TransactionHistory";
    }
    @GetMapping("/transactionHistory")
    public String getTransactionHistory(@RequestParam("accountNo") String accountNo, Model model) {
    	
        List<TransactionHistory> transactionList =td.getTransactionsByAccountNo(accountNo);
        
        model.addAttribute("transactionList", transactionList);
        return "TransactionHistory"; // JSP page name
    }
}
