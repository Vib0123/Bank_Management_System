package bank.Controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import bank.Model.BalanceDao;

@Controller
public class BalanceController {

    private final BalanceDao balanceDao;

    public BalanceController(BalanceDao balanceDao) {
        this.balanceDao = balanceDao;
    }

    // Show Balance
    @PostMapping("/showBalance")
    public String showBalance(@RequestParam("accountNo") String accountNo, Model model) {
        try {
            double balance = balanceDao.showBalance(accountNo);
            model.addAttribute("balance", balance);
            return "checkbalance"; // Redirect back to JSP page
        } catch (Exception e) {
            model.addAttribute("error", "Account not found or an error occurred.");
            return "errorPage"; // Redirect to an error page
        }
    }

    
   
}
