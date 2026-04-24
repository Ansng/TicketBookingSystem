package service;

import entity.Booking;
import entity.Flight;
import entity.User;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import repository.BookingDao;
import repository.FlightDao;


import java.util.List;

@Service
public class FlightServiceImpl implements FlightService {

    @Autowired
    private FlightDao flightDao;
    @Autowired
    private BookingDao bookingDao;

    @Autowired
    private HibernateTemplate hibernateTemplate;


    @Override
    public Flight getFlightById(int id) {
        return flightDao.getFlightById(id);
    }
    @Override
    public List<Flight> getAllFlights() {
        return flightDao.getAllFligts();

    }
    @Override
    @Transactional
    public void cancelTicket(int bookingId, int flightId) {
        bookingDao.deleteBooking(bookingId);

        // Flight ki seat +1 karo
        Flight f = flightDao.getFlightById(flightId);
        if (f != null) {
            f.setAvailableSeats(f.getAvailableSeats() + 1);
            flightDao.updateSeats(flightId);
        }
    }
    @Override
    public List<Booking> getAllBookings() {
        return bookingDao.getAllBookings();
    }

    @Override
    public List<Booking> getBookingsByUser(User user) {
        return bookingDao.getBookingsByUser(user);
    }

    @Override
    @Transactional
    public void incrementSeat(int flightId) {
        flightDao.incrementSeat(flightId);
    }
    public void saveFlight(Flight flight){
        flightDao.save(flight);
    }
}