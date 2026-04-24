package service;

import entity.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import repository.FlightDao;

import java.time.Duration;
import java.util.List;
@Service
public class ShowFlightsService {
    @Autowired
    private FlightDao flightDao;

    public List<Flight> getFlightsWithDuration(String source,String destination) {

        List<Flight> list = flightDao.getFlights(source,destination);  // ✔ DB se data

        for (Flight f : list) {

            if (f.getDepartureTime() != null && f.getArrivalTime() != null) {

                Duration d = Duration.between(
                        f.getDepartureTime(),
                        f.getArrivalTime()
                );

                long hours = d.toHours();
                long minutes = d.toMinutes() % 60;

                f.setJourneyDuration(hours + "h " + minutes + "m"); // ✔ set string
            }
        }

        return list;  // ✔ last me return
    }
}
