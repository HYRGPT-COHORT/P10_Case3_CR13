package com.deloitte.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.FlightDao;
import com.deloitte.model.Flight;

@Service
public class FlightServiceImpl implements FlightService {

    @Autowired
    private FlightDao flightDao;

    @Override
    public List<Flight> searchFlights(String source, String destination) {
        return flightDao.search(source, destination);
    }

	@Override
	public Flight getById(long flightId) {
		return flightDao.findById(flightId);

	}
}

