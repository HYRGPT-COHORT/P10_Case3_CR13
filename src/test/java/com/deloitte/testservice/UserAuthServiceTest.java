package com.deloitte.testservice;

import static org.junit.jupiter.api.Assertions.*;

import java.util.UUID;

import javax.sql.DataSource;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mock.web.MockServletContext;
import org.springframework.web.context.support.AnnotationConfigWebApplicationContext;

import com.deloitte.config.AppConfig;
import com.deloitte.exception.EmailAlreadyExistsException;
import com.deloitte.model.User;
import com.deloitte.service.AuthService;
import com.deloitte.service.UserService;

class UserAuthServiceTest {

    static AnnotationConfigWebApplicationContext context;
    static UserService userService;
    static AuthService authService;
    @Autowired private DataSource dataSource;


    @BeforeAll
    static void setUp() {
        context = new AnnotationConfigWebApplicationContext();
        context.setServletContext(new MockServletContext());
        context.register(AppConfig.class);
        context.refresh();

        userService = context.getBean(UserService.class);
        authService = context.getBean(AuthService.class);
    }

    private User buildUser(String email, String password, String role) {
        User u = new User();
        u.setEmail(email);
        u.setPassword(password);
        u.setConfirmPassword(password);
        u.setRole(role);
        return u;
    }
    
    private static final String EMAIL = "xendrex@gmail.com";
    private static final String PASSWORD = "opbro@123";

    private static final String wrongEmail = "noemail@gmail.com";
    private static final String wrongPassword = "wrong@123";
    @Test
    void testSignUp_Success() {
        String email = "test_" + UUID.randomUUID().toString().substring(0, 8) + "@mail.com";
        int rec = userService.signup(buildUser(email, "Pass@123", "USER"));
        assertTrue(rec > 0);
    }

//    @Test
//    void testSignUp_DuplicateEmail_ShouldFail() {
//        String email = "dup_" + UUID.randomUUID().toString().substring(0, 8) + "@mail.com";
//
//        assertTrue(userService.signup(buildUser(email, "Pass@123", "USER")) > 0);
//
//        assertThrows(EmailAlreadyExistsException.class, () ->
//                userService.signup(buildUser(email, "Pass@123", "USER")));
//    }
    @Test
    void testSignUpDuplicateEmailHardcoded() {
        assertTrue(userService.signup(buildUser(EMAIL, PASSWORD, "USER")) > 0);

        assertThrows(EmailAlreadyExistsException.class, () ->
                userService.signup(buildUser(EMAIL, PASSWORD, "USER")));
    }
    
    @Test
    void testLogin_Success() {
        String email = "login_" + UUID.randomUUID().toString().substring(0, 8) + "@mail.com";
        String password = "Pass@123";

        assertTrue(userService.signup(buildUser(email, password, "USER")) > 0);

        User logged = authService.authenticate(email, password);
        assertNotNull(logged);
        assertEquals(email, logged.getEmail());
        assertEquals("USER", logged.getRole());
    }

//    @Test
//    void testLogin_WrongPassword_ShouldReturnNull() {
//        String email = "wrongpw_" + UUID.randomUUID().toString().substring(0, 8) + "@mail.com";
//
//        assertTrue(userService.signup(buildUser(email, "Pass@123", "USER")) > 0);
//
//        User logged = authService.authenticate(email, "Wrong@123");
//        assertNull(logged);
//    }

    @Test
    void testLogin_WrongPassword_ShouldReturnNull_Hardcoded() {
        assertTrue(userService.signup(buildUser(EMAIL, PASSWORD, "USER")) > 0);

        User logged = authService.authenticate(EMAIL, "Wrong@123");
        assertNull(logged);
    }
    @AfterAll
    static void tearDown() {
        context.close();
    }
}