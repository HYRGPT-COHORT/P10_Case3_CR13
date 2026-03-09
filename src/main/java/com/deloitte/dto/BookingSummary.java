package com.deloitte.dto;

import java.time.LocalDate;


public class BookingSummary {
	 private long bookingId;
	    private LocalDate journeyDate;
	    private int seats;
	    private double totalPrice;
	    private String status;

	    private long flightId;
	    private String flightNumber;
	    private String source;
	    private String destination;
	    private String departureTime;
	    private String arrivalTime;

	    public long getBookingId() { return bookingId; }
	    public void setBookingId(long bookingId) { this.bookingId = bookingId; }
	    public LocalDate getJourneyDate() { return journeyDate; }
	    public void setJourneyDate(LocalDate journeyDate) { this.journeyDate = journeyDate; }
	    public int getSeats() { return seats; }
	    public void setSeats(int seats) { this.seats = seats; }
	    public double getTotalPrice() { return totalPrice; }
	    public void setTotalPrice(double totalPrice) { this.totalPrice = totalPrice; }
	    public String getStatus() { return status; }
	    public void setStatus(String status) { this.status = status; }
	    public long getFlightId() { return flightId; }
	    public void setFlightId(long flightId) { this.flightId = flightId; }
	    public String getFlightNumber() { return flightNumber; }
	    public void setFlightNumber(String flightNumber) { this.flightNumber = flightNumber; }
	    public String getSource() { return source; }
	    public void setSource(String source) { this.source = source; }
	    public String getDestination() { return destination; }
	    public void setDestination(String destination) { this.destination = destination; }
	    public String getDepartureTime() { return departureTime; }
	    public void setDepartureTime(String departureTime) { this.departureTime = departureTime; }
	    public String getArrivalTime() { return arrivalTime; }
	    public void setArrivalTime(String arrivalTime) { this.arrivalTime = arrivalTime; }
	}
