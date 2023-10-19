package com.bluster.controllers;

import com.bluster.controllers.api.AuthApi;
import com.bluster.requests.LoginRequest;
import com.bluster.requests.RegisterRequest;
import com.bluster.responses.LoginResponse;
import com.bluster.services.AuthServiceImpl;
import com.bluster.user.DTO.UserDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@CrossOrigin
@RequestMapping("/api/v1/auth")
public class AuthController implements AuthApi {

  private final AuthServiceImpl authService;

  @PostMapping("/register")
  ResponseEntity<UserDTO> register(@RequestBody RegisterRequest request) {
    return ResponseEntity.ok(authService.register(request));
  }

  @PostMapping("/login")
  ResponseEntity<LoginResponse> login(@RequestBody LoginRequest request) {
    return ResponseEntity.ok(authService.login(request));
  }

}
