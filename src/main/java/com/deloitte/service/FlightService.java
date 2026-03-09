package com.deloitte.service;

import java.util.List;
import com.deloitte.model.Flight;

public interface FlightService {
    List<Flight> searchFlights(String source, String destination);

	Flight getById(long flightId);
}
