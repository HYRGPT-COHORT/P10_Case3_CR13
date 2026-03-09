package com.deloitte.service;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.deloitte.dto.AddFlightDto;
import com.deloitte.dto.JourneyStatusRow;
import com.deloitte.model.Flight;
import org.springframework.dao.DuplicateKeyException;
import com.deloitte.dao.AdminFlightDao;


@Service
public class AdminServiceImpl implements AdminService {
	
    private final AdminFlightDao adminFlightDao;
    
    public AdminServiceImpl(AdminFlightDao adminFlightDao) {
        this.adminFlightDao = adminFlightDao;
    }

    private static final DateTimeFormatter HHMM = DateTimeFormatter.ofPattern("HH:mm");



	@Override
	public void addFlight(AddFlightDto dto) {
		Flight f = new Flight();
        f.setFlightNumber(dto.getFlightNumber().trim());
        f.setSource(dto.getSource().trim());
        f.setDestination(dto.getDestination().trim());
        f.setDepartureTime(dto.getDepartureTime().trim());
        f.setArrivalTime(dto.getArrivalTime().trim());
        f.setCapacity(dto.getCapacity());
        f.setPricePerSeat(dto.getPricePerSeat());
        
        try {
            adminFlightDao.insertFlight(f);
        } catch (DuplicateKeyException ex) {
            // DB unique constraint 
            throw ex;
        }
		
	}

	@Override
	public List<Flight> viewFlights() {
        return adminFlightDao.findAllFlights();

	}

	@Override
	public boolean isFlightNumberTaken(String flightNumber) {
        return adminFlightDao.existsByFlightNumber(flightNumber);
	}

	 private LocalDateTime journeyStart(JourneyStatusRow r) {
	        
	        LocalTime t;
	        try { t = LocalTime.parse(r.getDepartureTime(), HHMM); }
	        catch (Exception e) { t = LocalTime.MIDNIGHT; }
	        return LocalDateTime.of(r.getJourneyDate(), t);
	    }
	 
	  private LocalTime parseTimeSafe(String hhmm) {
	        try {
	            return LocalTime.parse(hhmm, HHMM);
	        } catch (Exception e) {
	            return null; 
	        }
	    }


	@Override
	public List<JourneyStatusRow> upcomingJourneys() {
		LocalDateTime now = LocalDateTime.now();
        List<JourneyStatusRow> all = adminFlightDao.fetchJourneyStatus();
        List<JourneyStatusRow> out = new ArrayList<>();
        for (JourneyStatusRow r : all) {
            if (r.getJourneyDate() == null) continue;
            if (!journeyStart(r).isBefore(now)) out.add(r); // now <= journeyStart => upcoming
        }
        return out;
	}



	@Override
	public List<JourneyStatusRow> completedJourneys() {
		LocalDateTime now = LocalDateTime.now();
        List<JourneyStatusRow> all = adminFlightDao.fetchJourneyStatus();
        List<JourneyStatusRow> out = new ArrayList<>();
        for (JourneyStatusRow r : all) {
            if (r.getJourneyDate() == null) continue;
            if (journeyStart(r).isBefore(now)) out.add(r); // journeyStart < now => completed
        }
        return out;
	}

	@Override
	public List<Flight> upcomingFlightsToday() {
		LocalTime now = LocalTime.now();
        List<Flight> all = viewFlights();
        List<Flight> out = new ArrayList<>();
        for (Flight f : all) {
            LocalTime dep = parseTimeSafe(f.getDepartureTime());
            if (dep != null && !dep.isBefore(now)) { // dep >= now
                out.add(f);
            }
        }
        return out;
	}

	@Override
	public List<Flight> completedFlightsToday() {
		LocalTime now = LocalTime.now();
        List<Flight> all = viewFlights();
        List<Flight> out = new ArrayList<>();
        for (Flight f : all) {
            LocalTime dep = parseTimeSafe(f.getDepartureTime());
            if (dep != null && dep.isBefore(now)) { // dep < now
                out.add(f);
            }
        }
        return out;
      }

}

