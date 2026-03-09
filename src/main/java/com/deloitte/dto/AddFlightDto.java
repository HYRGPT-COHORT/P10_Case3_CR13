package com.deloitte.dto;

import java.io.Serializable;

import javax.validation.constraints.DecimalMin;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;


public class AddFlightDto implements Serializable {

    @NotBlank(message = "Flight Number is required")
    @Size(max = 50, message = "Max 50 characters")
    private String flightNumber;

    @NotBlank(message = "Source is required")
    @Size(max = 50, message = "Max 50 characters")
    private String source;

    @NotBlank(message = "Destination is required")
    @Size(max = 50, message = "Max 50 characters")
    private String destination;

    @NotBlank(message = "Departure time is required")
    @Size(max = 50, message = "Max 50 characters")
    //  format: HH:mm
    @Pattern(regexp = "^([01]\\d|2[0-3]):[0-5]\\d$", message = "Use HH:mm (e.g., 09:30)")
    private String departureTime;

    @NotBlank(message = "Arrival time is required")
    @Size(max = 50, message = "Max 50 characters")
    @Pattern(regexp = "^([01]\\d|2[0-3]):[0-5]\\d$", message = "Use HH:mm (e.g., 13:45)")
    private String arrivalTime;

    @NotNull(message = "Capacity is required")
    @Min(value = 1, message = "Capacity must be at least 1")
    private Integer capacity;

    @NotNull(message = "Price per seat is required")
    @DecimalMin(value = "0.0", inclusive = true, message = "Price must be >= 0")
    private Double pricePerSeat;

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

    public Integer getCapacity() { return capacity; }
    public void setCapacity(Integer capacity) { this.capacity = capacity; }

    public Double getPricePerSeat() { return pricePerSeat; }
    public void setPricePerSeat(Double pricePerSeat) { this.pricePerSeat = pricePerSeat; }
}

