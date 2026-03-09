package com.deloitte.dao;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.*;
import org.springframework.stereotype.Repository;

import com.deloitte.dto.BookingSummary;
import com.deloitte.mapper.BookingRowMapper;
import com.deloitte.mapper.BookingSummaryRowMapper;
import com.deloitte.model.Booking;

@Repository
public class BookingDaoImpl implements BookingDao {

    private final JdbcTemplate jdbc;

    public BookingDaoImpl(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @Override
    public long createBooking(long userId, long flightId, LocalDate journeyDate, int seats,
                              double totalPrice, String status) {

        String sql = "INSERT INTO booking (booking_date, journey_date, seats, total_price, status, flight_id, user_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        KeyHolder kh = new GeneratedKeyHolder();

        jdbc.update(con -> {
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setDate(1, Date.valueOf(LocalDate.now()));
            ps.setDate(2, Date.valueOf(journeyDate));
            ps.setInt(3, seats);
            ps.setDouble(4, totalPrice);
            ps.setString(5, status);
            ps.setLong(6, flightId);
            ps.setLong(7, userId);
            return ps;
        }, kh);

        Number key = kh.getKey();
        if (key == null) throw new IllegalStateException("booking_id not generated");
        return key.longValue();
    }

    @Override
    public int getBookedSeats(long flightId, LocalDate journeyDate) {
        String sql = "SELECT COALESCE(SUM(seats),0) FROM booking " +
                     "WHERE flight_id = ? AND journey_date = ? AND status = 'CONFIRMED'";
        Integer total = jdbc.queryForObject(sql, Integer.class, flightId, Date.valueOf(journeyDate));
        return total == null ? 0 : total;
    }

    @Override
    public Booking findById(long bookingId) {
        String sql = "SELECT * FROM booking WHERE booking_id = ?";
        return jdbc.queryForObject(sql, new BookingRowMapper(), bookingId);
    }

	@Override
	public void updateStatus(long bookingId, String status) {
		 jdbc.update("UPDATE booking SET status=? WHERE booking_id=?", status, bookingId);
	}

	@Override
	public List<BookingSummary> findMyBookings(long userId) {
        String sql =
            "SELECT b.booking_id, b.journey_date, b.seats, b.total_price, b.status, " +
            "       f.flight_id, f.flight_number, f.source, f.destination, f.departure_time, f.arrival_time " +
            "FROM booking b " +
            "JOIN flight f ON f.flight_id = b.flight_id " +
            "WHERE b.user_id = ? " +
            "ORDER BY b.booking_id DESC";
        return jdbc.query(sql, new BookingSummaryRowMapper(), userId);
    }

	@Override
	 public BookingSummary findSummary(long bookingId) {
        String sql =
            "SELECT b.booking_id, b.journey_date, b.seats, b.total_price, b.status, " +
            "       f.flight_id, f.flight_number, f.source, f.destination, f.departure_time, f.arrival_time " +
            "FROM booking b " +
            "JOIN flight f ON f.flight_id = b.flight_id " +
            "WHERE b.booking_id = ?";
        return jdbc.queryForObject(sql, new BookingSummaryRowMapper(), bookingId);
    }

	@Override
	public boolean belongsToUser(long bookingId, long userId) {
        Integer c = jdbc.queryForObject(
            "SELECT COUNT(*) FROM booking WHERE booking_id = ? AND user_id = ?",
            Integer.class, bookingId, userId
        );
        return c != null && c > 0;
    }

	@Override
	 public int cancelBooking(long bookingId) {
        return jdbc.update(
            "UPDATE booking SET status = 'CANCELLED' WHERE booking_id = ? AND status <> 'CANCELLED'",
            bookingId
        );
    }
		
}
