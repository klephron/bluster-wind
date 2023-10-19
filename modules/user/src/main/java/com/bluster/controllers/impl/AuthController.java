package com.bluster.controllers.impl;

import com.bluster.controllers.API.AuthAPI;
import com.bluster.requests.LoginRequest;
import com.bluster.responses.LoginResponse;
import com.bluster.security.services.impl.AuthServiceImpl;
import com.bluster.requests.RegisterRequest;
import com.bluster.user.DTO.UserDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@CrossOrigin
@RequestMapping("/api/v1/auth")
public class AuthController implements AuthAPI {

  AuthServiceImpl authService;

  @PostMapping("/register")
  ResponseEntity<UserDTO> register(@RequestBody RegisterRequest request) {
    return ResponseEntity.ok(authService.register(request));
  }

  @PostMapping("/login")
  ResponseEntity<LoginResponse> login(LoginRequest request) {
    return ResponseEntity.ok(authService.login(request));
  }

}
