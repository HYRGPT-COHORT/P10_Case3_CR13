package com.deloitte.controller;


import com.deloitte.dto.AddFlightDto;
import com.deloitte.model.User;
import com.deloitte.service.AdminService;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.LocalTime;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

@Controller
@RequestMapping("/admin")
public class AdminController {
	  private final AdminService adminService;

	    public AdminController(AdminService adminService) {
	        this.adminService = adminService;
	    }
	    
	    private boolean isAdmin(HttpSession session) {
	        User u = (User) session.getAttribute("loggedInUser");
	        return u != null && u.getRole() != null && "ADMIN".equalsIgnoreCase(u.getRole());
	    }
	    
	    @GetMapping("/dashboard")
	    public String dashboard(HttpSession session) {
	        if (!isAdmin(session)) return "redirect:/auth/login";
	        return "admin-dashboard";
	    }
	    
	    @GetMapping("/add-flight")
	    public String addFlightForm(HttpSession session, Model model) {
	        if (!isAdmin(session)) return "redirect:/auth/login";
	        if (!model.containsAttribute("addFlightDto")) {
	            model.addAttribute("addFlightDto", new AddFlightDto());
	        }
	        return "admin/add-flight";
	    }
	    
	    @PostMapping("/add-flight")
	    public String addFlightSubmit(HttpSession session,
	                                  @Valid @ModelAttribute("addFlightDto") AddFlightDto addFlightDto,
	                                  BindingResult br,
	                                  RedirectAttributes ra) {
	        if (!isAdmin(session)) return "redirect:/auth/login";

	        // Unique validation before insert
	        if (!br.hasFieldErrors("flightNumber") && adminService.isFlightNumberTaken(addFlightDto.getFlightNumber().trim())) {
	            br.rejectValue("flightNumber", "flightNumber.exists", "Flight Number already exists");
	        }

	        if (br.hasErrors()) {
	            return "admin/add-flight";
	        }

	        try {
	            adminService.addFlight(addFlightDto);
	        } catch (DuplicateKeyException ex) {
	            br.rejectValue("flightNumber", "flightNumber.exists", "Flight Number already exists");
	            return "admin/add-flight";
	        }

	        ra.addFlashAttribute("successMsg", "Flight added successfully!");
	        return "redirect:/admin/view-flights";
	    }

	    @GetMapping("/view-flights")
	    public String viewFlights(HttpSession session, Model model,
	                              @ModelAttribute("successMsg") String successMsg) {
	        if (!isAdmin(session)) return "redirect:/auth/login";
	        model.addAttribute("flights", adminService.viewFlights());
	        model.addAttribute("today", LocalDate.now());
	        model.addAttribute("nowTime", LocalTime.now().withSecond(0).withNano(0).toString());
	        model.addAttribute("upcoming", adminService.upcomingFlightsToday());
	        model.addAttribute("completed", adminService.completedFlightsToday());
	        return "admin/view-flights";

	    }

}