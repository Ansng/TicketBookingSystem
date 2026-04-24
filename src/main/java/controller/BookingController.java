package controller;


import entity.Booking;
import entity.Flight;
import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import service.BookingService;
import service.FlightService;
import service.TotalDurationBtwFlights;

import javax.servlet.http.HttpSession;
import java.sql.SQLException;
import java.time.Duration;
import java.util.List;

@Controller
public class BookingController {

    @Autowired
    private BookingService bookingService;
    @Autowired
    private FlightService flightService;
    @Autowired
    private TotalDurationBtwFlights totalDurationBtwFlights;

    @RequestMapping(value = "/",method = RequestMethod.GET)
    public String bookTicket() {
        System.out.println("working");
        return "index";
    }

    @RequestMapping("/home")
    public String homePage() {
        return "index";
    }

    @RequestMapping("/showAll-availableSeats")
    public String showSeats(Model model) {
        List<Flight> list = flightService.getAllFlights();

        model.addAttribute("flightList", list);
        return "view-seats";
    }


    @RequestMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @RequestMapping("/signup")
    public String showSignupPage() {
        return "signup";
    }

    @RequestMapping(value = "/confirmBooking",method = RequestMethod.POST)
    public String confirm(@ModelAttribute Booking booking, Model m, HttpSession session, RedirectAttributes ra) {

        try {
            User user = (User) session.getAttribute("user");

            if (user == null) {
                ra.addFlashAttribute("msg", "Please login first to book a flight!");
                return "redirect:/login";
            }

            // 🔥 booking save
            bookingService.createBooking(booking, user, booking.getFlightId());

            // 🔥 DB se fresh booking nikaalo (VERY IMPORTANT)
            //List<Booking> savedBooking =  flightService.getBookingsByUser(user);
            // 🔥 total journey time
            List<Booking> bookings = flightService.getBookingsByUser(user);
            // 🔥 safety check
            if (bookings == null || bookings.isEmpty()) {
                return "error";
            }

// 🔥 last booking (latest)
            Booking savedBooking = bookings.get(bookings.size() - 1);

            Flight flight = savedBooking.getFlight();

            // 🔥 single flight duration calculate
            if (flight != null && flight.getDepartureTime() != null && flight.getArrivalTime() != null) {

                Duration d = Duration.between(
                        flight.getDepartureTime(),
                        flight.getArrivalTime()
                );

                long hours = d.toHours();
                long minutes = d.toMinutes() % 60;

                flight.setJourneyDuration(hours + "h " + minutes + "m");
            }


            String totalTime = totalDurationBtwFlights.calculateTotalJourneyTime(bookings);

            // 🔥 JSP data
            m.addAttribute("booking",savedBooking);
            m.addAttribute("totalJourneyTime", totalTime);

            //bookingService.generateTicketFile(savedBooking);
            bookingService.sendNotification("anmolkumar2498@gmail.com");

            return "ticket-success";

        } catch (SQLException e) {
            return "error";
        }

    }
    @RequestMapping("/bookFlight")
    public String showBookingForm(@RequestParam("id") int flightId, Model model) {

        model.addAttribute("fId", flightId);

        return "booking-form";
    }


}

