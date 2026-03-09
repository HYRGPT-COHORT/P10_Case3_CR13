package com.deloitte.daotest;

import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.UUID;

import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockServletContext;
import org.springframework.web.context.support.AnnotationConfigWebApplicationContext;

import com.deloitte.config.AppConfig;
import com.deloitte.dao.UserDao;
import com.deloitte.model.User;

class UserDaoTest {

    static AnnotationConfigWebApplicationContext context;
    static UserDao userDao;

    @BeforeAll
    static void setUp() {
        context = new AnnotationConfigWebApplicationContext();
        context.setServletContext(new MockServletContext());
        context.register(AppConfig.class);
        context.refresh();

        userDao = context.getBean(UserDao.class);
    }

    @Test
    void testInsertUser() {
        User user = new User();
        user.setEmail("loop_" + UUID.randomUUID().toString().substring(0, 8) + "@gmail.com");
        user.setPassword("Alice@123");
        user.setRole("USER");

        int rec = userDao.insertUser(user);
        assertTrue(rec > 0);
    }

    @Test
    void testInsertAdmin() {
        User user = new User();
        user.setEmail("admin_" + UUID.randomUUID().toString().substring(0, 8) + "@gmail.com");
        user.setPassword("Admin@12345");
        user.setRole("ADMIN");

        int rec = userDao.insertUser(user);
        assertTrue(rec > 0);
    }
}

