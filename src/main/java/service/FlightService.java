package service;

import entity.Booking;
import entity.Flight;
import entity.User;

import java.util.List;

public interface FlightService {
        Flight getFlightById(int id);
        List<Flight> getAllFlights();
        void cancelTicket(int bookingId, int flightId);
        List<Booking> getAllBookings();
        List<Booking> getBookingsByUser(User user);
        void incrementSeat(int flightId);
        public void saveFlight(Flight flight);
}
