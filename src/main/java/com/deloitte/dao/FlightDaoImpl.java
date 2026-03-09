package com.deloitte.dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.mapper.FlightRowMapper;
import com.deloitte.model.Flight;

@Repository
public class FlightDaoImpl implements FlightDao {

    private final JdbcTemplate jdbcTemplate;

    public FlightDaoImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public List<Flight> findAll() {
        String sql = "SELECT flight_id, flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat " +
                     "FROM flight ORDER BY flight_id DESC";
        return jdbcTemplate.query(sql, new FlightRowMapper());
    }

    @Override
    public List<Flight> search(String source, String destination) {
        String sql =
            "SELECT flight_id, flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat " +
            "FROM flight " +
            "WHERE LOWER(source) LIKE LOWER(?) AND LOWER(destination) LIKE LOWER(?) " +
            "ORDER BY flight_id DESC";
        String s = "%" + (source == null ? "" : source.trim()) + "%";
        String d = "%" + (destination == null ? "" : destination.trim()) + "%";
        return jdbcTemplate.query(sql, new FlightRowMapper(), s, d);
    }

    @Override
    public Flight findById(long flightId) {
        String sql =
            "SELECT flight_id, flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat " +
            "FROM flight WHERE flight_id = ?";
        return jdbcTemplate.queryForObject(sql, new FlightRowMapper(), flightId);
    }

	@Override
	 public int releaseSeats(long flightId, int seatsToRelease) {
        return jdbcTemplate.update(
            "UPDATE flight SET capacity = capacity + ? WHERE flight_id = ?",
            seatsToRelease, flightId
        );
    }
	
}

