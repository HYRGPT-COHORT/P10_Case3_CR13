package com.deloitte.service;

import java.util.List;

import org.springframework.stereotype.Component;


import com.deloitte.model.User;

public interface UserService {
	int signup(User user);
	List<User> getAllUsers(); 
	boolean register(User user);
	User findByEmailAndPassword(String email, String password);
}
