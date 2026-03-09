package com.deloitte.mapper;

import java.sql.Date;
import org.springframework.jdbc.core.RowMapper;
import com.deloitte.dto.BookingSummary;

public class BookingSummaryRowMapper implements RowMapper<BookingSummary> {
    @Override
    public BookingSummary mapRow(java.sql.ResultSet rs, int rowNum) throws java.sql.SQLException {
        BookingSummary s = new BookingSummary();
        s.setBookingId(rs.getLong("booking_id"));
        Date jd = rs.getDate("journey_date");
        s.setJourneyDate(jd == null ? null : jd.toLocalDate());
        s.setSeats(rs.getInt("seats"));
        s.setTotalPrice(rs.getDouble("total_price"));
        s.setStatus(rs.getString("status"));

        s.setFlightId(rs.getLong("flight_id"));
        s.setFlightNumber(rs.getString("flight_number"));
        s.setSource(rs.getString("source"));
        s.setDestination(rs.getString("destination"));
        s.setDepartureTime(rs.getString("departure_time"));
        s.setArrivalTime(rs.getString("arrival_time"));
        return s;
    }
}


