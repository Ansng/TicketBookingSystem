package controller;

import entity.Booking;
import entity.Flight;
import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import repository.FlightDao;
import service.FlightService;
import service.ShowFlightsService;

import javax.servlet.http.HttpSession;
import java.util.List;
@Controller
public class FlightController {
    @Autowired
    private FlightDao flightDao;
    @Autowired
    private FlightService flightService;
    @Autowired
    private ShowFlightsService timeDuration;

    @RequestMapping("/searchFlights")
    public String search(@RequestParam("source") String from,
                         @RequestParam("destination") String to, Model m) {

        List<Flight> list=timeDuration.getFlightsWithDuration(from,to);
        m.addAttribute("flights", list);
        return "flights-list";
    }
    @GetMapping("/getUpdatedSeats")
    @ResponseBody
    public int getUpdatedSeats(@RequestParam("id") int flightId) {
        Flight f = flightService.getFlightById(flightId);
        if (f!=null) {
            return f.getAvailableSeats();
        }
        return 0;
    }
    @RequestMapping("/show-seats")
    public String showAllSeats(Model model) {

        List<Flight> allFlights = flightService.getAllFlights();

        model.addAttribute("flightList", allFlights);

        return "view-seats";
    }

    @RequestMapping(value = "/view-my-bookings", method = RequestMethod.GET)
    public String viewBookings(Model m, HttpSession session) {

        //System.out.println("View Bookings Controller Call");

        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        List<Booking> list;


        if ("ADMIN".equals(user.getRole())) {
            list = flightService.getAllBookings();
        }
        else {
            list = flightService.getBookingsByUser(user);
        }

        m.addAttribute("userBookings", list);

        return "view-bookings";
    }


    @RequestMapping("/cancelBooking/{bookingId}/{flightId}")
    public String cancelBooking(@PathVariable("bookingId") int bId, @PathVariable("flightId") int fId, Model m) {


        flightService.incrementSeat(fId);
        flightService.cancelTicket(bId, fId);

        m.addAttribute("msg", "Aapki ticket kamyabi se cancel ho gayi hai aur seat update kar di gayi hai.");
        return "redirect:/view-my-bookings";
    }


}
