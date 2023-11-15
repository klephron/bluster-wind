package com.bluster.user.controller;

import com.bluster.security.UserDetailsImpl;
import com.bluster.user.controller.api.UserApi;
import com.bluster.user.controller.mapper.UserMapper;
import com.bluster.user.controller.model.UserDTO;
import com.bluster.user.model.UserData;
import com.bluster.user.service.api.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@CrossOrigin
public class UserController implements UserApi {

    private final UserService userService;
    private final UserMapper userMapper;

    @Override
    public ResponseEntity<UserDTO> getProfile() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        UserData userData = userService.getProfile(userId);
        UserDTO userDTO = userMapper.mapFromUserData(userData);
        return new ResponseEntity<>(userDTO, HttpStatus.OK);
    }

    @Override
    public ResponseEntity<UserDTO> getAnotherProfile(Long userId) {
        return new ResponseEntity<>(userMapper.mapFromUserData(userService.getProfile(userId)), HttpStatus.OK);
    }
}
