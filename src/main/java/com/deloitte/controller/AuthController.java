package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.deloitte.dto.LoginDto;
import com.deloitte.model.User;
import com.deloitte.service.AuthService;
import com.deloitte.service.UserService;

@Controller
@RequestMapping("/auth")
public class AuthController {

    private static final Logger logger = LoggerFactory.getLogger(AuthController.class);

    
    @Autowired
    private AuthService authService;
    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/signup")
    public String signupPage(Model model) {
    	logger.debug("GET /auth/signup");
        model.addAttribute("user", new User());
        return "signup";
    }
    @PostMapping("/signup")
    public String doSignup(@Valid @ModelAttribute("user") User user,
                           BindingResult bindingResult,
                           HttpSession session,
                           Model model,      
                           org.springframework.web.servlet.mvc.support.RedirectAttributes ra) {
    	System.out.println("Post signup handler");
        logger.info("POST /auth/signup attempt for email={}", user.getEmail());

        if (user.getRole() != null) {
        	user.setRole(user.getRole().trim().toUpperCase());
        	logger.debug("Normalized role for email={} role={}", user.getEmail(), user.getRole());
        }

        if (user.getPassword() != null && user.getConfirmPassword() != null
                && !user.getPassword().equals(user.getConfirmPassword())) {
            bindingResult.rejectValue("confirmPassword", "password.mismatch", "Passwords do not match");
            logger.warn("Signup password mismatch for email={}", user.getEmail());
        }

        if (bindingResult.hasErrors()) {
        	logger.warn("Signup validation failed for email={}", user.getEmail());
        	return "signup";
        }

        boolean ok = userService.register(user);
        if (!ok) {
        	logger.warn("Signup failed (email exists) for email={}", user.getEmail());
            model.addAttribute("error", "Email already exists.");
            return "signup";
        }
        
        logger.info("Signup success for email={} role={}", user.getEmail(), user.getRole());

//        User dbUser = userService.findByEmail(user.getEmail());
        
        session.setAttribute("loggedInUser", user);
        session.setAttribute("role", user.getRole());

        String next = (String) session.getAttribute("NEXT_URL");
        if (next != null) {
            session.removeAttribute("NEXT_URL");
            logger.debug("Redirecting after signup to NEXT_URL for email={} next={}", user.getEmail(), next);
            return "redirect:" + next;
        }

        return "login";
    }

    @GetMapping("/login")
    public String loginPage(Model model) {
    	 logger.debug("GET /auth/login");
        model.addAttribute("loginDto", new LoginDto());
        return "login";
    }

    @PostMapping("/login")
    public String doLogin(@Valid @ModelAttribute("loginDto") LoginDto loginDto,
                          BindingResult bindingResult,
                          HttpSession session,
                          Model model) {
    	
        logger.info("POST /auth/login attempt for email={}", loginDto.getEmail());


        if (bindingResult.hasErrors()) {
        	logger.warn("Login validation failed for email={}", loginDto.getEmail());
        	return "login";
        }

        User user = authService.authenticate(loginDto.getEmail(), loginDto.getPassword());
        System.out.println(user);
        if (user == null) {
        	 logger.error("Login failed (invalid credentials) for email={}", loginDto.getEmail());
            model.addAttribute("errorMessage", "Invalid email or password.");
            return "login";
        }

        logger.info("Login success for email={} role={}", user.getEmail(), user.getRole());
        
        session.setAttribute("loggedInUser", user);
        session.setAttribute("role", user.getRole());

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
        	logger.debug("Redirecting to admin dashboard for email={}", user.getEmail());
        	return "admin-dashboard";
        }
        logger.debug("Redirecting to user dashboard for email={}", user.getEmail());

        return "user-dashboard";


    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        Object u = session.getAttribute("loggedInUser");
        if (u instanceof User) {
            logger.info("Logout for email={}", ((User) u).getEmail());
        } else {
            logger.info("Logout (no user in session)");
        }
        session.invalidate();
        return "redirect:/"; 
    }
}
