package com.deloitte.service;

import java.util.List;

import com.deloitte.model.Ticket;

public interface TicketService {
    void addPassenger(long bookingId, String name, String gender, int age, java.time.LocalDate journeyDate, String seatNo);
    List<Ticket> getTickets(long bookingId);
}