package com.bluster.user.controller;

import com.bluster.user.controller.api.AuthApi;
import com.bluster.user.request.LoginRequest;
import com.bluster.user.request.RegisterRequest;
import com.bluster.user.response.LoginResponse;
import com.bluster.user.service.AuthServiceImpl;
import com.bluster.user.model.dto.UserDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class AuthController implements AuthApi {

  private final AuthServiceImpl authService;

  public ResponseEntity<UserDTO> register(@RequestBody RegisterRequest request) {
    return ResponseEntity.ok(authService.register(request));
  }

  public ResponseEntity<LoginResponse> login(@RequestBody LoginRequest request) {
    return ResponseEntity.ok(authService.login(request));
  }

}
