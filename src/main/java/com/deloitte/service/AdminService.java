package com.deloitte.service;

import java.util.List;
import com.deloitte.dto.AddFlightDto;
import com.deloitte.dto.JourneyStatusRow;
import com.deloitte.model.Flight;

public interface AdminService {
	void addFlight(AddFlightDto dto);
    List<Flight> viewFlights();
    boolean isFlightNumberTaken(String flightNumber);
    List<JourneyStatusRow> upcomingJourneys();
    List<JourneyStatusRow> completedJourneys();
    List<Flight> upcomingFlightsToday();
    List<Flight> completedFlightsToday();
}
