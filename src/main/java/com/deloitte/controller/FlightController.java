package com.deloitte.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;

@Controller


public class FlightController {

	@Autowired
    private FlightService flightService;

    @GetMapping("/search-flights")
    public String searchFlights(@RequestParam(value = "source", required = false) String source,
                                @RequestParam(value = "destination", required = false) String destination,
                                Model model) {

        if (source != null && destination != null) {
            List<Flight> flights = flightService.searchFlights(source, destination);
            model.addAttribute("flights", flights);
        }
        return "/user/search-flights";
    }
}

