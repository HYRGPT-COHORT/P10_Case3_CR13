package com.deloitte.service;

import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.deloitte.dao.BookingDao;
import com.deloitte.dao.FlightDao;
import com.deloitte.dao.TicketDao;
import com.deloitte.dto.BookingSummary;
import com.deloitte.model.Ticket;

@Service
public class MyBookingsServiceImpl implements MyBookingsService {

    private final BookingDao bookingDao;
    private final TicketDao ticketDao;
    private final FlightDao flightDao;

    public MyBookingsServiceImpl(BookingDao bookingDao, TicketDao ticketDao, FlightDao flightDao) {
        this.bookingDao = bookingDao;
        this.ticketDao = ticketDao;
        this.flightDao = flightDao;
    }

    @Override
    public List<BookingSummary> getMyBookings(long userId) {
        return bookingDao.findMyBookings(userId);
    }

    @Override
    public List<Ticket> viewTickets(long bookingId, long userId) {
        return ticketDao.findTicketsForUserBooking(bookingId, userId);
    }

    @Transactional
    @Override
    public void cancelBooking(long bookingId, long userId) {
        if (!bookingDao.belongsToUser(bookingId, userId)) {
            throw new IllegalArgumentException("Unauthorized cancellation");
        }

        BookingSummary summary = bookingDao.findSummary(bookingId);
        if (summary.getStatus() != null && "CANCELLED".equalsIgnoreCase(summary.getStatus())) {
            return; 
        }

        // seats to release = number of confirmed tickets (best) else booking.seats (fallback)
        int confirmedTickets = ticketDao.countConfirmedTickets(bookingId);
        int seatsToRelease = ticketDao.cancelConfirmedTickets(bookingId);

        
//        int seatsToRelease = confirmedTickets > 0 ? confirmedTickets : summary.getSeats();

        // 1) cancel booking
        int updated = bookingDao.cancelBooking(bookingId);
        if (updated == 0) return;

        // 2) cancel tickets
        ticketDao.cancelConfirmedTickets(bookingId);

        // 3) release seats back to flight
        if (seatsToRelease > 0) {
            flightDao.releaseSeats(summary.getFlightId(), seatsToRelease);
        }
    }
}

