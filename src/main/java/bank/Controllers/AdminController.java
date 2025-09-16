package bank.Controllers;

import bank.Model.AdminDao;
import bank.Model.AdminModel;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Optional;

@Controller
public class AdminController {

    @Autowired
    private AdminDao adminDao;

    @RequestMapping("/adminlogin")
    public String loginAdmin() {
        return "loginAdmin";
    }

    @RequestMapping("/admindash")
    public String Admin() {
        return "Adminlanding";
    }

    @RequestMapping("/Adminprofile")
    public String AdminProfile() {
        return "AdminProfile";
    }

    // ✅ Admin Login Handler
    @PostMapping("/loginA")
    public String loginAdmin(@RequestParam("username") String username,
                             @RequestParam("password") String password,
                             Model model, HttpSession session) {
        Optional<AdminModel> admin = adminDao.loginAdmin(username, password, session);

        if (admin.isPresent()) {
            session.setAttribute("admin", admin.get());  // Store admin in session
            return "redirect:/admindash"; // Redirect to admin dashboard
        } else {
            model.addAttribute("error", "Invalid username or password!");
            return "loginAdmin"; // Redirect back to login page with error
        }
    }
    @RequestMapping("/updateAdminProfile")
    public String updateAdminProfile(@RequestParam("adminId") Integer adminId,
                                      @RequestParam("adminName") String name,
                                      @RequestParam("adminUsername") String username,
                                      @RequestParam("adminPassword") String password,
                                      HttpSession session, Model model) {
        // Create a new AdminModel object to hold the updated information
        AdminModel updatedAdmin = new AdminModel();
        updatedAdmin.setId(adminId);
        updatedAdmin.setName(name);
        updatedAdmin.setUsername(username);
        updatedAdmin.setPassword(password);

        // Call the updateAdmin method from the AdminDao to update the admin details in the database
        int result = adminDao.updateAdmin(updatedAdmin);

        if (result > 0) {
            // Update session attributes if the update is successful
            session.setAttribute("adminName", name);
            session.setAttribute("adminUsername", username);
            session.setAttribute("adminPassword", password);
            
            model.addAttribute("successMessage", "Profile updated successfully!");
            return "AdminProfile"; // Redirect to the profile page or the desired page after update
        } else {
            model.addAttribute("error", "Update failed. Try again.");
            return "AdminProfile"; // Stay on the profile page if there's an error
        }
    }


    // ✅ Admin Registration Handler
    @RequestMapping("/registerAdmin")
    public String showAdminRegistrationForm() {
        return "adminRegistration";  // Ensure "AdminRegistration.jsp" exists in `WEB-INF/views/`
    }

    // ✅ Handle Admin Registration
    @PostMapping("/registerAdminn")
    public String registerAdmin(@RequestParam("name") String name,
                                @RequestParam("user") String username,
                                @RequestParam("pass") String password,
                                Model model) {
        AdminModel admin = new AdminModel();
        admin.setName(name);
        admin.setUsername(username);
        admin.setPassword(password);

        int result = adminDao.registerAdmin(admin);

        if (result > 0) {
            return "redirect:/admindash"; // Redirect to login page after successful registration
        } else {
            model.addAttribute("error", "Registration failed! Try again.");
            return "adminRegistration"; // Stay on the registration page if there’s an error
        }
    }
}