package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Booking;

public class BookingRowMapper implements RowMapper<Booking> {

    @Override
    public Booking mapRow(ResultSet rs, int rowNum) throws SQLException {
        Booking b = new Booking();

       
        b.setBookingId(rs.getLong("booking_id"));

        LocalDate bookingDate = rs.getDate("booking_date") == null ? null : rs.getDate("booking_date").toLocalDate();
        LocalDate journeyDate = rs.getDate("journey_date") == null ? null : rs.getDate("journey_date").toLocalDate();

        b.setBookingDate(bookingDate);
        b.setJourneyDate(journeyDate);

        b.setSeats(rs.getInt("seats"));
        b.setTotalPrice(rs.getDouble("total_price"));
        b.setStatus(rs.getString("status"));

        b.setFlightId(rs.getLong("flight_id"));
        b.setUserId(rs.getLong("user_id"));

        return b;
    }
}

