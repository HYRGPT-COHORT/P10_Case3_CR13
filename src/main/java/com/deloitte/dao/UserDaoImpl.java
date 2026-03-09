package com.deloitte.dao;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Repository;

import com.deloitte.model.User;
import com.deloitte.mapper.UserRowMapper;


@Repository
public class UserDaoImpl implements UserDao {
	
	@Autowired
	JdbcTemplate jdbcTemplate;
	
	@Override
	public int insertUser(User user) {
		String sql = "INSERT INTO user (email, password, role) VALUES (?,?,?)";
		int result = jdbcTemplate.update(sql ,  user.getEmail() , user.getPassword(),user.getRole());
		return result;
	}
	

	public List<User> getAllUsers() {
		String sql = "select * from user";
		List<User> users = new ArrayList<User>();
		try {
			users = jdbcTemplate.query(sql, new UserRowMapper());
			return users;
		} catch(Exception e) {
			return null;
		}
		
	}


	@Override
	public boolean existsByEmail(String email) {
		String sql = "SELECT COUNT(*) FROM user WHERE email = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);
        return count != null && count > 0;
	}


	@Override
	public int save(User user) {
		String sql = "INSERT INTO user (email, password, role) VALUES (?, ?, ?)";
        return jdbcTemplate.update(sql, user.getEmail(), user.getPassword(), user.getRole());
	}


	@Override
	public User findByEmailAndPassword(String email, String password) {
		System.out.println(email+" "+ password);
        String sql = "SELECT * FROM user WHERE email = ? AND password = ?";
//        List<User> list = jdbcTemplate.query(sql, new UserRowMapper(), email, password);
//        System.out.println(list);
//        return list.isEmpty() ? null : list.get(0);
        try {
        	User user = jdbcTemplate.queryForObject(sql,new UserRowMapper(),email,password);
        	System.out.println(user.getEmail() + " " +  user.getPassword());
        	return user;
        }catch(Exception e) {
        	return null;
        }
    }

	

}

