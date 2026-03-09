package com.deloitte.dao;

import java.util.List;

import com.deloitte.dto.JourneyStatusRow;
import com.deloitte.model.Flight;

public interface AdminFlightDao {
    boolean existsByFlightNumber(String flightNumber);
    long insertFlight(Flight flight);
    List<Flight> findAllFlights();
    List<JourneyStatusRow> fetchJourneyStatus();

}
