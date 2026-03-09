package com.deloitte.service;

import java.time.LocalDate;

public interface BookingService {
    long startBooking(long userId, long flightId, LocalDate journeyDate, int passengers);
    void confirmBooking(long bookingId);
}