package com.deloitte.service;

import java.util.List;
import java.util.ArrayList;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.UserDao;
import com.deloitte.exception.EmailAlreadyExistsException;
import com.deloitte.model.User;


@Service
public class UserServiceImpl implements UserService {
	
	
	@Autowired
	UserDao userDao;

	@Override
	public int signup(User user) {
        boolean exists = userDao.getAllUsers().stream()
                .anyMatch(u -> u.getEmail().equalsIgnoreCase(user.getEmail()));

        if (exists) {
            throw new EmailAlreadyExistsException(
                    user.getEmail(),
                    EmailAlreadyExistsException.Flow.SIGNUP
            );
        }
        return userDao.insertUser(user);
    }

	@Override
	public List<User> getAllUsers() {
		
		return userDao.getAllUsers();
	}

	@Override
	public boolean register(User user) {
        String email = user.getEmail() == null ? null : user.getEmail().trim().toLowerCase();
        if (email == null || email.isBlank()) return false;

        if (userDao.existsByEmail(email)) return false;

        user.setEmail(email);
        userDao.save(user); 
        return true;
    }

	@Override
	public User findByEmailAndPassword(String email, String password) {

		return userDao.findByEmailAndPassword(email, password);
	}
}

