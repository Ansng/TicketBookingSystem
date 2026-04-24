package controller;

import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.UserService;

import javax.servlet.http.HttpSession;

@Controller
public class SignUpController {
    @Autowired
    private UserService userService;

    @RequestMapping(value = "/processSignup",method = RequestMethod.POST)
    public String handleSignup(@ModelAttribute User user, @RequestParam(value = "image", required = false) MultipartFile file, Model m) {
        try {
            user.setRole("USER");
            userService.registerUser(user, file);
        }catch (Exception e) {
            e.printStackTrace();
            m.addAttribute("msg", "Signup Successful ✅ Please login");
        }
        return "login";
    }
    @PostMapping("/processLogin")
    public String handleLogin(@RequestParam("email") String email,
                              @RequestParam("password") String pass,
                              HttpSession session, Model m) {

        User user = userService.login(email, pass);

        if (user != null) {

            session.setAttribute("user", user);

            if ("ADMIN".equals(user.getRole())) {
                session.setAttribute("admin", user);
            }

            m.addAttribute("msg", "login successful");
            return "index";

        } else {
            m.addAttribute("error", "Invalid credentials");
            return "login";
        }
    }

}
