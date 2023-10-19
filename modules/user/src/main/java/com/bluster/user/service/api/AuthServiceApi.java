package com.bluster.user.service.api;

import com.bluster.user.request.LoginRequest;
import com.bluster.user.request.RegisterRequest;
import com.bluster.user.response.LoginResponse;
import com.bluster.user.model.dto.UserDTO;
import org.springframework.lang.NonNull;

public interface AuthServiceApi {

  UserDTO register(@NonNull RegisterRequest request);

  LoginResponse login(@NonNull LoginRequest request);
}
