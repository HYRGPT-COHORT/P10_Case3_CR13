package com.deloitte.service;

import java.util.List;

import com.deloitte.dto.BookingSummary;
import com.deloitte.model.Ticket;

public interface  MyBookingsService {
	List<BookingSummary> getMyBookings(long userId);
    List<Ticket> viewTickets(long bookingId, long userId);
    void cancelBooking(long bookingId, long userId);

}
