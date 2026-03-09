package com.deloitte.dao;

import java.util.List;
import com.deloitte.model.Flight;

public interface FlightDao {
    List<Flight> findAll();
    List<Flight> search(String source, String destination);
    Flight findById(long flightId);
    int releaseSeats(long flightId, int seatsToRelease);

}