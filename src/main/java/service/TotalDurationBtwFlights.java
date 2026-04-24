package service;

import entity.Booking;
import entity.Flight;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.util.List;

@Service
public class TotalDurationBtwFlights {
    public String calculateTotalJourneyTime(List<Booking> bookings) {

        long totalMinutes = 0;

        for (Booking b : bookings) {

            Flight f = b.getFlight();

            if (f != null && f.getDepartureTime() != null && f.getArrivalTime() != null) {

                Duration d = Duration.between(
                        f.getDepartureTime(),
                        f.getArrivalTime()
                );

                totalMinutes += d.toMinutes();   // 🔥 add karte jao
            }
        }

        long hours = totalMinutes / 60;
        long minutes = totalMinutes % 60;

        return hours + "h " + minutes + "m";
    }

}
