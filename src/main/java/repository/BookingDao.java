package repository;

import entity.Booking;
import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.sql.SQLException;
import java.util.List;

@Repository
public class BookingDao {
    @Autowired
    private HibernateTemplate hibernateTemplate;
    @Transactional
    public int saveBooking(Booking booking) throws SQLException {
        try {
            return (Integer) hibernateTemplate.save(booking);
        } catch (Exception e) {
            throw new SQLException("Database error while saving booking: " + e.getMessage());
        }
    }
    @Transactional
    public void deleteBooking(int bookingId) {
        Booking b = hibernateTemplate.get(Booking.class, bookingId);

        if (b != null) {
            User user = b.getUser();

            if (user != null) {
                user.getBookings().remove(b);
            }

            b.setUser(null);

            hibernateTemplate.delete(b);
        }
    }

    public List<Booking> getAllBookings() {
        return hibernateTemplate.loadAll(Booking.class);
    }


    public List<Booking> getBookingsByUser(User user) {
        return hibernateTemplate.execute(session ->
                session.createQuery("from Booking where user = :user", Booking.class)
                        .setParameter("user", user)
                        .getResultList()
        );
    }



    public Booking getById(int id){
        return hibernateTemplate.get(Booking.class,id);
    }

}
