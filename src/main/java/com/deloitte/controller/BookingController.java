package com.deloitte.controller;

import java.time.LocalDate;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import com.deloitte.model.Booking;
import com.deloitte.model.Flight;
import com.deloitte.model.PassengerForm;
import com.deloitte.model.User;
import com.deloitte.service.BookingService;
import com.deloitte.service.FlightService;
import com.deloitte.service.TicketService;

@Controller
public class BookingController {

	private final FlightService flightService;
    private final BookingService bookingService;
    private final TicketService ticketService;

    public BookingController(FlightService flightService,
                             BookingService bookingService,
                             TicketService ticketService) {
        this.flightService = flightService;
        this.bookingService = bookingService;
        this.ticketService = ticketService;
    }


    // Entry point from search-flights: /book?flightId=3
    @GetMapping("/book")
    public String book(@RequestParam("flightId") long flightId,
                       @RequestParam(value = "journeyDate", required = false)
                       @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate journeyDate,
                       HttpSession session) {

        User u = (User) session.getAttribute("loggedInUser");

        String next = "/booking/form?flightId=" + flightId;
        if (journeyDate != null) {
            next += "&journeyDate=" + journeyDate; 
        }

        if (u == null) {
            session.setAttribute("NEXT_URL", next);
            return "redirect:/auth/login";
        }
        return "redirect:" + next;
    }

    // Screen 1: booking form
    @GetMapping("/booking/form")
    public String showForm(@RequestParam("flightId") long flightId,
                           @RequestParam(value = "journeyDate", required = false)
                           @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate journeyDate,
                           Model model) {

        Flight flight = flightService.getById(flightId);
        
//        if (flight == null) throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Flight not found");

        model.addAttribute("flight", flight);

        Booking form = new Booking();
        form.setFlightId(flightId);
        form.setJourneyDate(journeyDate != null ? journeyDate : LocalDate.now());
        form.setSeats(1);
        model.addAttribute("bookingForm", form);

        return "user/booking-form";
    }

    @PostMapping("/booking/form")
    public String submitForm(@Valid @ModelAttribute("bookingForm") Booking bookingForm,
                             BindingResult br,
                             HttpSession session,
                             Model model) {

        Flight flight = flightService.getById(bookingForm.getFlightId());
        if (flight == null) {
            br.rejectValue("flightId", "flightId.invalid", "Invalid flight");
        }

        model.addAttribute("flight", flight);

        if (br.hasErrors()) return "user/booking-form";
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) {
            session.setAttribute("NEXT_URL", "/booking/form?flightId=" + bookingForm.getFlightId());
            return "redirect:/auth/login";
        }

        try {
            int seats = bookingForm.getSeats(); 

            long bookingId = bookingService.startBooking(
                    u.getUserId(),
                    bookingForm.getFlightId(),
                    bookingForm.getJourneyDate(),
                    seats
            );

            session.setAttribute("BOOKING_ID", bookingId);
            session.setAttribute("PAX_TOTAL", seats);  
            session.setAttribute("PAX_INDEX", 1);
            session.setAttribute("JOURNEY_DATE", bookingForm.getJourneyDate());

            return "redirect:/booking/passenger";
        } catch (IllegalArgumentException ex) {
            model.addAttribute("error", ex.getMessage());
            return "user/booking-form";
        }
    }
    
    // Screen 2: add passenger 
    @GetMapping("/booking/passenger")
    public String showPassenger(HttpSession session, Model model) {

        Long bookingId = (Long) session.getAttribute("BOOKING_ID");
        Integer total = (Integer) session.getAttribute("PAX_TOTAL");
        Integer index = (Integer) session.getAttribute("PAX_INDEX");

        if (bookingId == null || total == null || index == null) {
            return "redirect:/user/dashboard";
        }

        model.addAttribute("bookingId", bookingId);
        model.addAttribute("paxTotal", total);
        model.addAttribute("paxIndex", index);
        model.addAttribute("isLast", index.equals(total));

        if (!model.containsAttribute("passengerForm")) {
            model.addAttribute("passengerForm", new PassengerForm());
        }

        return "user/add-passengers";
    }

    @PostMapping("/booking/passenger")
    public String submitPassenger(@Valid @ModelAttribute("passengerForm") PassengerForm form,
                                  BindingResult br,
                                  HttpSession session,
                                  Model model) {

        Long bookingId = (Long) session.getAttribute("BOOKING_ID");
        Integer total = (Integer) session.getAttribute("PAX_TOTAL");
        Integer index = (Integer) session.getAttribute("PAX_INDEX");
        LocalDate journeyDate = (LocalDate) session.getAttribute("JOURNEY_DATE");

        if (bookingId == null || total == null || index == null || journeyDate == null) {
            return "redirect:/user/dashboard";
        }

        if (br.hasErrors()) {
            model.addAttribute("bookingId", bookingId);
            model.addAttribute("paxTotal", total);
            model.addAttribute("paxIndex", index);
            model.addAttribute("isLast", index.equals(total));
            return "user/add-passengers";
        }

        // seat label 
        String seatNo = "S" + index;

        ticketService.addPassenger(bookingId, form.getPassengerName(), form.getGender(),
                                         form.getAge(), journeyDate, seatNo);

        if (index < total) {
            session.setAttribute("PAX_INDEX", index + 1);
            return "redirect:/booking/passenger";
        }

        bookingService.confirmBooking(bookingId);
        return "redirect:/booking/confirm";
    }
    

    // Screen 3: confirmation
    @GetMapping("/booking/confirm")
    public String confirm(HttpSession session, Model model) {
        Long bookingId = (Long) session.getAttribute("BOOKING_ID");
        if (bookingId == null) return "redirect:/user/dashboard";

        model.addAttribute("bookingId", bookingId);
        return "user/booking-confirmation";
    }
    	

}