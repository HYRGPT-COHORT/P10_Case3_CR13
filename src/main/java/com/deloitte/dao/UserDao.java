package com.deloitte.dao;

import java.util.List;

import com.deloitte.model.User;


public interface UserDao {
	int insertUser(User user);
//	int updateUser(User user);
//	int deleteCustomer(long user_Id);
//	User getCustomerById(long user_Id);
	List<User>getAllUsers();
    boolean existsByEmail(String email);
    int save(User user);
    User findByEmailAndPassword(String email, String password);


}
