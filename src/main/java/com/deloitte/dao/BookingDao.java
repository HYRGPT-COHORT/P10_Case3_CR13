package com.deloitte.dao;

import java.time.LocalDate;
import java.util.List;

import com.deloitte.dto.BookingSummary;
import com.deloitte.model.Booking;

public interface BookingDao {
    long createBooking(long userId, long flightId, LocalDate journeyDate, int seats, double totalPrice, String status);
    int getBookedSeats(long flightId, LocalDate journeyDate);
    Booking findById(long bookingId);
	void updateStatus(long bookingId, String string);
	List<BookingSummary> findMyBookings(long userId);
    BookingSummary findSummary(long bookingId);
    boolean belongsToUser(long bookingId, long userId);
    int cancelBooking(long bookingId); 
}
