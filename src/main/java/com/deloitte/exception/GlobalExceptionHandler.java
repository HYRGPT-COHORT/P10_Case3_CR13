package com.deloitte.exception;

import com.deloitte.model.User;
import com.deloitte.model.Booking;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

@ControllerAdvice
public class GlobalExceptionHandler {

	 @ExceptionHandler(EmailAlreadyExistsException.class)
	    public ModelAndView handleEmailAlreadyExists(EmailAlreadyExistsException ex) {
	        ModelAndView mv = new ModelAndView();
	        mv.addObject("errorMessage", ex.getMessage());

	        if (ex.getFlow() == EmailAlreadyExistsException.Flow.SIGNUP) {
	            mv.setViewName("signup");     
	            mv.addObject("user", new User()); 
	        } else {
	            mv.setViewName("profile");    
	        }
	        return mv;
	    }
	 
	 @ExceptionHandler(BookingValidationException.class)
	    public ModelAndView handleBookingValidation(BookingValidationException ex) {
	        ModelAndView mv = new ModelAndView();
	        mv.setViewName("booking-form"); 
	        mv.addObject("errorMessage", ex.getMessage());

	       
	        mv.addObject("bookingForm", new Booking());

	        return mv;
	    }
}
