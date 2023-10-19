package com.bluster.user.controller.api;

import com.bluster.user.request.LoginRequest;
import com.bluster.user.request.RegisterRequest;
import com.bluster.user.response.LoginResponse;
import com.bluster.user.model.dto.UserDTO;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestBody;

public interface AuthApi {

  ResponseEntity<UserDTO> register(@RequestBody RegisterRequest request);

  ResponseEntity<LoginResponse> login(@RequestBody LoginRequest request);
}
