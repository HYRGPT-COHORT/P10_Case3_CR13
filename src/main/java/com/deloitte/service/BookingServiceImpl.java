package com.deloitte.service;

import java.time.LocalDate;

import org.springframework.stereotype.Service;

import com.deloitte.dao.BookingDao;
import com.deloitte.model.Flight;
import com.deloitte.exception.BookingValidationException;


@Service
public class BookingServiceImpl implements BookingService {

    private final BookingDao bookingDao;
    private final FlightService flightService;

    public BookingServiceImpl(BookingDao bookingDao, FlightService flightService) {
        this.bookingDao = bookingDao;
        this.flightService = flightService;
    }

    @Override
    public long startBooking(long userId, long flightId, LocalDate journeyDate, int passengers) {
        if (passengers < 1 || passengers > 10) {
            throw new BookingValidationException("Maximum 10 passengers allowed");
        }

        Flight flight = flightService.getById(flightId);

        int alreadyBooked = bookingDao.getBookedSeats(flightId, journeyDate);
        int available = flight.getCapacity() - alreadyBooked;

        if (available < passengers) {
            throw new BookingValidationException("Not enough seats available");
        }

        double totalPrice = passengers * flight.getPricePerSeat();

        return bookingDao.createBooking(
                userId,
                flightId,
                journeyDate,
                passengers,
                totalPrice,
                "CONFIRMED"
        );
    }

	@Override
	public void confirmBooking(long bookingId) {
		bookingDao.updateStatus(bookingId, "CONFIRMED");
	}
}
