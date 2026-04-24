package service;

import entity.Booking;
import entity.User;

import java.sql.SQLException;
import java.util.List;

public interface BookingService {
    int createBooking(Booking booking, User user,int flightId) throws SQLException;

    List<Booking> getAdultBookings(List<Booking> allBookings);

    //void generateTicketFile(List<Booking> b);

    void sendNotification(String email);

}
