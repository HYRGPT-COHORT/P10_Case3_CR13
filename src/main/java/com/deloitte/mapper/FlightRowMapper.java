package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Flight;

public class FlightRowMapper implements RowMapper<Flight> {
    @Override
    public Flight mapRow(ResultSet rs, int rowNum) throws SQLException {
        Flight f = new Flight();
        f.setFlightId(rs.getLong("flight_id"));
        f.setFlightNumber(rs.getString("flight_number"));
        f.setSource(rs.getString("source"));
        f.setDestination(rs.getString("destination"));
        f.setDepartureTime(rs.getString("departure_time"));
        f.setArrivalTime(rs.getString("arrival_time"));
        f.setCapacity(rs.getInt("capacity"));
        f.setPricePerSeat(rs.getDouble("price_per_seat"));
        return f;
    }
}

