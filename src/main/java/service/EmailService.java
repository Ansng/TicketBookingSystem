package service;

import entity.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import repository.FlightDao;

@Service
public class EmailService {
    @Autowired
    private JavaMailSender mailSender;
    @Autowired
    private FlightDao flightDao;

    @Async
    public void sendBookingEmail(String to, String name, int flightId) {

        try {
            SimpleMailMessage msg = new SimpleMailMessage();


            msg.setTo(to);
            msg.setSubject("Flight Booking Confirmed ✈️");

            msg.setText(
                    "Hello " + name + ",\n\n" +
                            "Your flight booking is confirmed.\n" +
                            "Flight ID: " + flightId + "\n\n" +
                            "Thank you for choosing us!"
            );

            mailSender.send(msg);

        } catch (Exception e) {
            System.out.println("Email failed: " + e.getMessage());
        }
    }
}
