package com.deloitte.service;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Service;

import com.deloitte.dao.TicketDao;
import com.deloitte.model.Ticket;

@Service
public class TicketServiceImpl implements TicketService {

    private final TicketDao ticketDao;

    public TicketServiceImpl(TicketDao ticketDao) {
        this.ticketDao = ticketDao;
    }

    @Override
    public void addPassenger(long bookingId, String name, String gender, int age, LocalDate journeyDate, String seatNo) {
        ticketDao.createTicket(bookingId, name, gender, age, journeyDate, seatNo, "ACTIVE");
    }

    @Override
    public List<Ticket> getTickets(long bookingId) {
        return ticketDao.findByBookingId(bookingId);
    }
}
