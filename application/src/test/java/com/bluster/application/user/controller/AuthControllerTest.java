package com.bluster.application.user.controller;

import static org.junit.jupiter.api.Assertions.*;

import com.bluster.user.request.RegisterRequest;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders;

import com.bluster.application.TestExtension;
import com.bluster.user.controller.model.UserDTO;
import com.fasterxml.jackson.databind.ObjectMapper;

import jakarta.transaction.Transactional;

/**
 * AuthControllerTest
 */
@SpringBootTest
@AutoConfigureMockMvc
@ExtendWith({ TestExtension.class })
@Transactional
public class AuthControllerTest {

    static private final ObjectMapper objectMapper = new ObjectMapper();

    @Autowired
    private MockMvc mockMvc;

    @Test
    public void register() throws Exception {
        RegisterRequest registerRequest = new RegisterRequest("user", "1997-03-10", "+79195693482", "Saint-Petersburg",
                "male",
                "password");
        String request = objectMapper.writeValueAsString(registerRequest);

        MvcResult result = mockMvc.perform(MockMvcRequestBuilders.post("/api/v1/auth/register")
                .content(request)
                .contentType(MediaType.APPLICATION_JSON)
                .accept(MediaType.APPLICATION_JSON))
                .andReturn();

        UserDTO response = objectMapper.readValue(result.getResponse().getContentAsString(), UserDTO.class);

        assertAll(
                () -> assertEquals(200, result.getResponse().getStatus())
                // im tired
        );

    }

}
