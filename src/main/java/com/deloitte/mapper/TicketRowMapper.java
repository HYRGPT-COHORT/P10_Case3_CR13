package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Ticket;

public class TicketRowMapper implements RowMapper<Ticket> {

    @Override
    public Ticket mapRow(ResultSet rs, int rowNum) throws SQLException {
        Ticket t = new Ticket();

   
        t.setPnrNo(rs.getLong("pnr_no"));
        t.setPassengerName(rs.getString("passenger_name"));
        t.setGender(rs.getString("gender"));

        int age = rs.getInt("age");
        t.setAge(rs.wasNull() ? null : age);

        LocalDate journeyDate = rs.getDate("journey_date") == null ? null : rs.getDate("journey_date").toLocalDate();
        t.setJourneyDate(journeyDate);

        t.setSeatNo(rs.getString("seat_no"));
        t.setBookingId(rs.getLong("booking_id"));
        t.setStatus(rs.getString("status"));

        return t;
    }
}
