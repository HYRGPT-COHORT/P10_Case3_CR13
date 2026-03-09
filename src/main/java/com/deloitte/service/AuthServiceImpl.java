package com.deloitte.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.UserDao;
import com.deloitte.model.User;

@Service
public class AuthServiceImpl implements AuthService {

    @Autowired
    private UserDao userDao;

    @Override
    public User authenticate(String email, String password) {
        return userDao.findByEmailAndPassword(email, password);
    }
}
