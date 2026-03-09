package com.deloitte.controller;

import java.util.List;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.deloitte.dto.BookingSummary;
import com.deloitte.model.Ticket;
import com.deloitte.model.User;
import com.deloitte.service.MyBookingsService;


@Controller
@RequestMapping("/user")
public class MyBookingsController {
	private final MyBookingsService myBookingsService;

    public MyBookingsController(MyBookingsService myBookingsService) {
        this.myBookingsService = myBookingsService;
    }

    @GetMapping("/my-bookings")
    public String myBookings(HttpSession session, Model model) {
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) return "redirect:/auth/login";

        List<BookingSummary> bookings = myBookingsService.getMyBookings(u.getUserId());
        model.addAttribute("bookings", bookings);
        return "user/my-bookings";
    }

    @GetMapping("/bookings/{bookingId}/tickets")
    public String viewTickets(@PathVariable long bookingId, HttpSession session, Model model) {
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) return "redirect:/auth/login";

        List<Ticket> tickets = myBookingsService.viewTickets(bookingId, u.getUserId());
        model.addAttribute("tickets", tickets);
        model.addAttribute("bookingId", bookingId);
        return "user/view-tickets";
    }

    @PostMapping("/bookings/{bookingId}/cancel")
    public String cancel(@PathVariable long bookingId, HttpSession session) {
        User u = (User) session.getAttribute("loggedInUser");
        if (u == null) return "redirect:/auth/login";

        myBookingsService.cancelBooking(bookingId, u.getUserId());
        return "redirect:/user/my-bookings";
    }
}
