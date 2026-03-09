package com.deloitte.dao;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.*;
import org.springframework.stereotype.Repository;

import com.deloitte.mapper.TicketRowMapper;
import com.deloitte.model.Ticket;

@Repository
public class TicketDaoImpl implements TicketDao {

    private final JdbcTemplate jdbc;

    public TicketDaoImpl(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @Override
    public long createTicket(long bookingId, String passengerName, String gender, int age,
                             LocalDate journeyDate, String seatNo, String status) {

        String sql = "INSERT INTO ticket (passenger_name, gender, age, journey_date, seat_no, booking_id, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        KeyHolder kh = new GeneratedKeyHolder();

        jdbc.update(con -> {
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, passengerName);
            ps.setString(2, gender);
            ps.setInt(3, age);
            ps.setDate(4, Date.valueOf(journeyDate));
            ps.setString(5, seatNo);
            ps.setLong(6, bookingId);
            ps.setString(7,  "ACTIVE");
            return ps;
        }, kh);

        Number key = kh.getKey();
        if (key == null) throw new IllegalStateException("pnr_no not generated");
        return key.longValue();
    }

    @Override
    public List<Ticket> findByBookingId(long bookingId) {
        String sql = "SELECT * FROM ticket WHERE booking_id = ? ORDER BY pnr_no ASC";
        return jdbc.query(sql, new TicketRowMapper(), bookingId);
    }

	@Override
	 public List<Ticket> findTicketsForUserBooking(long bookingId, long userId) {
        // Prevents another user from viewing your tickets
        String sql =
            "SELECT t.* " +
            "FROM ticket t " +
            "JOIN booking b ON b.booking_id = t.booking_id " +
            "WHERE t.booking_id = ? AND b.user_id = ? " +
            "ORDER BY t.pnr_no ASC";
        return jdbc.query(sql, new TicketRowMapper(), bookingId, userId);
    }

	@Override
	public int cancelConfirmedTickets(long bookingId) {
        return jdbc.update(
            "UPDATE ticket SET status = 'CANCELLED' WHERE booking_id = ? AND status = 'ACTIVE'",
            bookingId
        );
    }

	@Override
	 public int countConfirmedTickets(long bookingId) {
        Integer c = jdbc.queryForObject(
            "SELECT COUNT(*) FROM ticket WHERE booking_id = ? AND status = 'ACTIVE'",
            Integer.class, bookingId
        );
        return c == null ? 0 : c;
    }
}

