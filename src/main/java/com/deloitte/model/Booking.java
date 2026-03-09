package com.deloitte.model;

import java.time.LocalDate;

import javax.validation.constraints.Max;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotNull;

import org.springframework.format.annotation.DateTimeFormat;

public class Booking {
	 	@NotNull
	    private Long flightId;
	 	
	 	@NotNull
		@Min(value = 1, message = "Minimum 1 passenger required")
		@Max(value = 10, message = "Maximum 10 passengers allowed")
	 	private Integer seats;
		
	 	 @NotNull
		 @DateTimeFormat(pattern = "yyyy-MM-dd")
		private LocalDate journeyDate;
	 
	 	private Long bookingId;


	  
	    private LocalDate bookingDate;
	    
	    
	    private Double totalPrice;
	    
	     
	    private String status;
	    
	   
	    private Long userId;
	    

	  
	    

	    // getters/setters
	    public Long getFlightId() { return flightId; }
	    public void setFlightId(Long flightId) { this.flightId = flightId; }
	    public LocalDate getJourneyDate() { return journeyDate; }
	    public void setJourneyDate(LocalDate journeyDate) { this.journeyDate = journeyDate; }
	    public Integer getSeats() { return seats; }
	    public void setSeats(Integer seats) { this.seats = seats; }
		public void setPassengers(Integer seats) {
			this.seats = seats;
			
		}
		public void setBookingId(long bookingId) {
			this.bookingId=bookingId;
			
		}
		public void setBookingDate(LocalDate bookingDate) {
			this.bookingDate=bookingDate;
			
		}
		public void setTotalPrice(double totalPrice) {
			this.totalPrice = totalPrice;
			
		}
		public void setStatus(String status) {
			this.status=status;
			
		}
		public void setUserId(long userId) {
			this.userId=userId;
			
		}
}

