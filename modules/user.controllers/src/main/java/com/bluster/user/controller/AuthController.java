package com.bluster.user.controller;

import com.bluster.user.controller.api.AuthApi;
import com.bluster.user.controller.mapper.UserMapper;
import com.bluster.user.controller.model.UserDTO;
import com.bluster.user.model.UserData;
import com.bluster.user.request.LoginRequest;
import com.bluster.user.request.RegisterRequest;
import com.bluster.user.response.LoginResponse;
import com.bluster.user.service.AuthServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class AuthController implements AuthApi {

    private final AuthServiceImpl authService;
    private final UserMapper userMapper;

    public ResponseEntity<UserDTO> register(@RequestBody RegisterRequest request) {

        UserData user = userMapper.mapFromRegisterRequest(request);

        UserData registeredUser = authService.register(user);

        return new ResponseEntity<>(userMapper.mapFromUserData(registeredUser), HttpStatus.OK);
    }

    public ResponseEntity<LoginResponse> login(@RequestBody LoginRequest request) {

        UserData userData = userMapper.mapFromLoginRequest(request);

        LoginResponse loginResponse = new LoginResponse(authService.login(userData));
        return new ResponseEntity<>(loginResponse, HttpStatus.OK);
    }

}
