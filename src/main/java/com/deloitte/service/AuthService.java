package com.deloitte.service;

import com.deloitte.model.User;

public interface  AuthService {
	  User authenticate(String email, String password);
}

