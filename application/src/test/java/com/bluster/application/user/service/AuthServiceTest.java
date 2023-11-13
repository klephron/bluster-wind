package com.bluster.application.user.service;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import com.bluster.application.TestExtension;
import com.bluster.user.request.RegisterRequest;
import com.bluster.user.service.api.AuthService;

import jakarta.transaction.Transactional;

/**
 * AuthServiceTest
 */
@SpringBootTest
@ExtendWith({ TestExtension.class })
@Transactional
public class AuthServiceTest {

    @Autowired
    public AuthService authService;

//    @Test
//    public void register() {
//        RegisterRequest request = new RegisterRequest("user", "1997-03-10", "+79195693482", "Saint-Petersburg", "male",
//                "password");
//        var userDTO = authService.register(request);
//        assertAll(
//                () -> assertEquals(userDTO.getUsername(), request.getUsername()),
//                () -> assertEquals(userDTO.getPhone(), request.getPhone()),
//                () -> assertEquals(userDTO.getBirthDate(), request.getBirthDate()),
//                () -> assertEquals(userDTO.getSex(), request.getSex()),
//                () -> assertEquals(userDTO.getLocation(), request.getLocation()),
//                () -> assertEquals(userDTO.getAccountType(), "PUBLIC"));
//
//    }

}
