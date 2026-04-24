package controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;

@Controller
public class LogOutController {

    @RequestMapping("/logout")
    public String logout(HttpSession session, Model m) {

        session.invalidate();
        m.addAttribute("msg", "Logout Successful 👋");
        m.addAttribute("type", "success");

        return "index";
    }

}
