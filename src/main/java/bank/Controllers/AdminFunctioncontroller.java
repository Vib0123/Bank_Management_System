package bank.Controllers;

import bank.Model.BalanceDao;
import bank.Model.SavingAccount;
import bank.Model.SavingAccountDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class AdminFunctioncontroller {

    
    private SavingAccountDAO savingAccountDAO;
    private BalanceDao balanceDao;


    

	
    public AdminFunctioncontroller(SavingAccountDAO savingAccountDAO, BalanceDao balanceDao) {
		super();
		this.savingAccountDAO = savingAccountDAO;
		this.balanceDao = balanceDao;
	}
    @PostMapping("/deposit")
    public String depositMoney(@RequestParam("accountNumber") String accountNumber,
                               @RequestParam("amount") double amount,
                               RedirectAttributes redirectAttributes) {
        int result = balanceDao.Deposite(accountNumber, amount);
        if (result > 0) {
            redirectAttributes.addFlashAttribute("message", "Deposit Successful!");
        } else {
            redirectAttributes.addFlashAttribute("message", "Deposit Failed. Please try again.");
        }
        return "redirect:/admindash";
    }
	
    @PostMapping("/withdraw")
    public String withdrawMoney(@RequestParam("accountNumber") String accountNumber,
                                @RequestParam("amount") double amount,
                                RedirectAttributes redirectAttributes) {
        int result = balanceDao.withdrow(accountNumber, amount);
        if (result > 0) {
            redirectAttributes.addFlashAttribute("message", "Withdrawal Successful!");
        } else {
            redirectAttributes.addFlashAttribute("message", "Insufficient Balance or Invalid Account!");
        }
        return "redirect:/admindash";
    }
	
	
	
    // Show all saving accounts
    @GetMapping("/Showusers")
    public String viewAllSavingAccounts(Model model) {
        List<SavingAccount> accounts = savingAccountDAO.getAllSavingAccounts();
        System.out.println(accounts);
        model.addAttribute("accounts", accounts);
        return "AllUsers"; // JSP page name
    }

    // Delete a saving account
    @PostMapping("/deleteSavingAccount")
    public String deleteSavingAccount(@RequestParam("accountNo") String accountNo) {
        savingAccountDAO.deleteSavingAccount(accountNo);
        return "redirect:/Showusers";
    }
}
