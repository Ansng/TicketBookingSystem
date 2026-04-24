package controller;

import entity.Flight;
import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import repository.FlightDao;
import service.FlightService;

import javax.servlet.http.HttpSession;

@Controller
public class AdminDashBoard {
    @Autowired
    private FlightService flightService;
    @Autowired
    private FlightDao flightDao;

    @GetMapping("/admin/dashboard")
    public String adminDashboard(HttpSession session) {

        if(session.getAttribute("admin") == null) {
            return "redirect:/login";
        }

        return "admin-dashboard";
    }
    @GetMapping("/admin/addSeat/{id}")
    public String addSeat(@PathVariable int id, HttpSession session) {

        if(session.getAttribute("admin") == null) {
            return "redirect:/login";
        }

        flightService.incrementSeat(id);
        return "redirect:/showAll-availableSeats";
    }
    @GetMapping("/admin/removeSeat/{id}")
    public String removeSeat(@PathVariable int id, HttpSession session) {

        if(session.getAttribute("admin") == null) {
            return "redirect:/login";
        }

        flightDao.updateSeats(id);
        return "redirect:/showAll-availableSeats";
    }
    // 👉 Form open
    @GetMapping("/admin/add-flight")
    public String showAddFlightPage(HttpSession session) {

        User user = (User) session.getAttribute("user");

        // 🔒 security check
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        return "add-flight";
    }

    // 👉 Save flight
    @PostMapping("/admin/save-flight")
    public String saveFlight(@ModelAttribute Flight flight,
                             RedirectAttributes ra,
                             HttpSession session) {

        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        flightService.saveFlight(flight);

        ra.addFlashAttribute("msg", "Flight Added Successfully ✈️");

        return "redirect:/admin/add-flight";
    }

}
