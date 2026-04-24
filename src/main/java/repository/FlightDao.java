package repository;

import entity.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class FlightDao {
    @Autowired
    private HibernateTemplate hibernateTemplate;

    public List<Flight> getFlights(String source, String destination) {

        String query = "FROM Flight WHERE source=?0 AND destination=?1";
        return (List<Flight>) hibernateTemplate.find(query, source, destination);
    }
    @Transactional
    public void updateSeats(int flightId) {
        Flight flight = hibernateTemplate.get(Flight.class, flightId);
        if (flight != null && flight.getAvailableSeats() > 0) {
            flight.setAvailableSeats(flight.getAvailableSeats() - 1);
            hibernateTemplate.update(flight);
        }
    }
    public Flight getFlightById(int id) {

        return hibernateTemplate.get(Flight.class, id);
    }

    public List<Flight> getAllFligts() {
        return hibernateTemplate.loadAll(Flight.class);

    }
    public void incrementSeat(int flightId) {
         String hql = "update Flight set availableSeats = availableSeats + 1 where id = :id";

        hibernateTemplate.execute(session -> {
            return session.createQuery(hql)
                    .setParameter("id", flightId)
                    .executeUpdate();
        });
    }
    @Transactional
    public void save(Flight flight){
        hibernateTemplate.save(flight);
    }
}
