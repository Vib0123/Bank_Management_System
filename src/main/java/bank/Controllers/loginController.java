package bank.Controllers;

import java.sql.*;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import bank.Model.SavingAccount;
import bank.Model.SavingAccountDAO;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class loginController {
    private final SavingAccountDAO savingAccountDAO;

    public loginController(SavingAccountDAO savingAccountDAO) {
        this.savingAccountDAO = savingAccountDAO;
    }

    @RequestMapping("/createAccount")
    public String createAccount() {
        return "SavingAccount";
    }
    @RequestMapping("/user")
    public String userlanding() {
        return "UserLanding";
    }

    @RequestMapping(path= "/register", method = RequestMethod.POST)
    public String registerUser(
            @RequestParam("name") String name,
            @RequestParam("dob") String dob,
            @RequestParam("email") String email,
            @RequestParam("address") String address,
            @RequestParam("aadhar") String aadharNo,
            @RequestParam("pan") String panNo,
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("phone") String phoneNo,
            Model model) {

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date dateOfBirth = sdf.parse(dob);
            SavingAccount newUser = new SavingAccount(0, "", name, new java.sql.Date(dateOfBirth.getTime()), email, address, aadharNo, panNo, username, password, phoneNo);
            
            String generatedAccountNo = savingAccountDAO.insertSavingAccount(newUser);
            if (generatedAccountNo != null) {
                model.addAttribute("message", "Registration Successful! Account No: " + generatedAccountNo);
                return "login";
            } else {
                model.addAttribute("error", "Registration Failed! Try Again.");
                return "login";
            }
        } catch (ParseException e) {
            model.addAttribute("error", "Invalid Date Format!");
            return "register";
        }
        
    }
    
    @RequestMapping(path= "/loginUser", method = RequestMethod.POST)
    public String loginUser(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpServletRequest request,
            Model model) {

        SavingAccount user = savingAccountDAO.authenticateUser(username, password);

        if (user != null) {
            // Create session and store user data
        	HttpSession session = request.getSession();
        	session.setAttribute("id", user.getId());
        	session.setAttribute("accountNo", user.getAccountNo());
        	session.setAttribute("name", user.getName());
        	session.setAttribute("dob", user.getDateOfBirth());
        	session.setAttribute("email", user.getEmail());
        	session.setAttribute("address", user.getAddress());
        	session.setAttribute("aadhar", user.getAadharNo());
        	session.setAttribute("pan", user.getPanNo());
        	session.setAttribute("username", user.getUsername());
        	session.setAttribute("password", user.getPassword());
        	session.setAttribute("phone", user.getPhoneNo());


            return "UserLanding"; // Redirect to user dashboard
        } else {
            model.addAttribute("error", "Invalid Username or Password!");
            return "login"; // Redirect to login page with error
        }
    }

    // Logout Controller
    @RequestMapping("/logout")
    public String logout(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // Destroy session
        }
        return "login"; // Redirect to login page
    }
    @RequestMapping("/profile")
    public String Profile() {
    	return "UserProfile";
    }
    @RequestMapping(path = "/updateProfile", method = RequestMethod.POST)
    public String updateProfile(
            @RequestParam("id") int id,
            @RequestParam("accountNo") String accountNo,
            @RequestParam("name") String name,
            @RequestParam("dob") String dob,
            @RequestParam("email") String email,
            @RequestParam("address") String address,
            @RequestParam("aadhar") String aadharNo,
            @RequestParam("pan") String panNo,
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("phone") String phoneNo,
            HttpSession session,
            Model model) {

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date dateOfBirth = sdf.parse(dob);

            SavingAccount updatedUser = new SavingAccount(id, accountNo, name, new java.sql.Date(dateOfBirth.getTime()), email, address, aadharNo, panNo, username, password, phoneNo);
            boolean isUpdated = savingAccountDAO.updateSavingAccount(updatedUser);

            if (isUpdated) {
                session.setAttribute("name", name);
                session.setAttribute("dob", dob);
                session.setAttribute("email", email);
                session.setAttribute("address", address);
                session.setAttribute("aadhar", aadharNo);
                session.setAttribute("pan", panNo);
                session.setAttribute("username", username);
                session.setAttribute("password", password);
                session.setAttribute("phone", phoneNo);
                
                model.addAttribute("message", "Profile updated successfully!");
            } else {
                model.addAttribute("error", "Profile update failed. Please try again.");
            }
            return "UserProfile";

        } catch (ParseException e) {
            model.addAttribute("error", "Invalid Date Format! Use YYYY-MM-DD.");
            return "UserProfile";
        }
    }

}
