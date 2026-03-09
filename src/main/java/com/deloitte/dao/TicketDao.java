package com.deloitte.dao;

import java.time.LocalDate;
import java.util.List;

import com.deloitte.model.Ticket;

public interface TicketDao {
    long createTicket(long bookingId, String passengerName, String gender, int age,
                      LocalDate journeyDate, String seatNo, String status);
    List<Ticket> findByBookingId(long bookingId);
    List<Ticket> findTicketsForUserBooking(long bookingId, long userId);
    int cancelConfirmedTickets(long bookingId);
    int countConfirmedTickets(long bookingId);
}