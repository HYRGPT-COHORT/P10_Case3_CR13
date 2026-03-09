package com.deloitte.dao;

import com.deloitte.dto.JourneyStatusRow;
import com.deloitte.model.Flight;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;


@Repository
public class AdminFlightDaoImpl implements AdminFlightDao {
	
    private final JdbcTemplate jdbc;

    public AdminFlightDaoImpl(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }


	@Override
	public boolean existsByFlightNumber(String flightNumber) {
		Integer c = jdbc.queryForObject(
	            "SELECT COUNT(*) FROM flight WHERE flight_number = ?",
	            Integer.class,
	            flightNumber
	        );
	        return c != null && c > 0;
	}

	@Override
	 public long insertFlight(Flight f) throws DuplicateKeyException {
        String sql = "INSERT INTO flight (flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        KeyHolder kh = new GeneratedKeyHolder();
        jdbc.update(con -> {
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, f.getFlightNumber());
            ps.setString(2, f.getSource());
            ps.setString(3, f.getDestination());
            ps.setString(4, f.getDepartureTime());
            ps.setString(5, f.getArrivalTime());
            ps.setInt(6, f.getCapacity());
            ps.setDouble(7, f.getPricePerSeat());
            return ps;
        }, kh);

        Number key = kh.getKey();
        if (key == null) throw new IllegalStateException("flight_id not generated");
        return key.longValue();
    }

	@Override
	public List<Flight> findAllFlights() {
        String sql = "SELECT flight_id, flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat " +
                     "FROM flight ORDER BY flight_id DESC";
        return jdbc.query(sql, (rs, rowNum) -> {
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
        });
    }


	@Override
	public List<JourneyStatusRow> fetchJourneyStatus() {
        String sql =
            "SELECT f.flight_number, b.journey_date, f.departure_time, " +
            "       COUNT(*) AS total_bookings, COALESCE(SUM(b.seats),0) AS total_passengers, " +
            "       COALESCE(SUM(b.total_price),0) AS total_revenue " +
            "FROM booking b " +
            "JOIN flight f ON f.flight_id = b.flight_id " +
            "WHERE b.status = 'ACTIVE' " +
            "GROUP BY f.flight_number, b.journey_date, f.departure_time " +
            "ORDER BY b.journey_date DESC, f.departure_time DESC";

        return jdbc.query(sql, (rs, i) -> {
            JourneyStatusRow r = new JourneyStatusRow();
            r.setFlightNumber(rs.getString("flight_number"));
            Date jd = rs.getDate("journey_date");
            r.setJourneyDate(jd == null ? null : jd.toLocalDate());
            r.setDepartureTime(rs.getString("departure_time"));
            r.setTotalBookings(rs.getInt("total_bookings"));
            r.setTotalPassengers(rs.getInt("total_passengers"));
            r.setTotalRevenue(rs.getDouble("total_revenue"));
            return r;
        });
	}

}
