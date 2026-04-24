package service;

import entity.Booking;
import entity.Flight;
import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import repository.BookingDao;
import repository.FlightDao;

import java.io.FileWriter;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class BookingServiceImpl implements BookingService{
    @Autowired
    private BookingDao bookingDao;
    @Autowired
    private FlightDao flightDao;
    @Autowired
    private EmailService emailService;

    @Override
    @Transactional(rollbackFor = SQLException.class)
    public int createBooking(Booking booking, User user,int flightId) throws SQLException {
        booking.setUser(user);

        booking.setStatus("CONFIRMED");

        Flight flight = flightDao.getFlightById(flightId);
        booking.setFlight(flight);

        flightDao.updateSeats(booking.getFlightId());
        int result=bookingDao.saveBooking(booking);
        emailService.sendBookingEmail(user.getEmail(), user.getName(),flightId);
        return result;
    }

    @Override
    public List<Booking> getAdultBookings(List<Booking> allBookings) {
        return allBookings.stream()
                .filter(b -> b.getAge() > 18)
                .collect(Collectors.toList());
    }

//    @Override
//    public void generateTicketFile(List<Booking> b) {
//        try (FileWriter writer = new FileWriter("ticket_" + b.getBookingId() + ".txt")) {
//            writer.write("--- Airline Ticket ---\n");
//            writer.write("Passenger: " + b.getPassengerName() + "\nStatus: " + b.getStatus());
//        } catch (IOException e) {
//            System.err.println("File writing error: " + e.getMessage());
//        }
//    }

    @Override
    public void sendNotification(String email) {
        new Thread(() -> {
            try {
                Thread.sleep(2000);
                System.out.println("Email sent successfully to: " + email);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }).start();
    }

}
