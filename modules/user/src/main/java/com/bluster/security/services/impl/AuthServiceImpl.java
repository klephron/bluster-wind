package com.bluster.security.services.impl;

import com.bluster.requests.LoginRequest;
import com.bluster.requests.RegisterRequest;
import com.bluster.responses.LoginResponse;
import com.bluster.security.JwtService;
import com.bluster.security.UserAlreadyExistsException;
import com.bluster.security.UserDetailsImpl;
import com.bluster.security.services.API.AuthServiceAPI;
import com.bluster.user.DTO.UserDTO;
import com.bluster.user.SexEnum;
import com.bluster.user.mapper.UserMapper;
import com.bluster.user.model.UserEntity;
import com.bluster.user.repository.AccountTypeRepository;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.lang.NonNull;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Date;

@Service
@Transactional
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthServiceAPI {

  private final UserRepository userRepository;
  private final AccountTypeRepository accountTypeRepository;
  private final PasswordEncoder passwordEncoder;
  private final JwtService jwtService;
  private final AuthenticationManager authenticationManager;
  private final UserMapper userMapper;

  public UserDTO register(@NonNull RegisterRequest request) {

      if(userRepository.existsByUsername(request.getUsername())) {
        throw new UserAlreadyExistsException();
      }

    var user = UserEntity.builder()
      .username(request.getUsername())
      .birthDate(Date.valueOf(request.getBirthDate()))
      .sex(SexEnum.valueOf(request.getSex()))
      .password(passwordEncoder.encode(request.getPassword()))
      .accountTypeId(accountTypeRepository.findById(1L).get())
      .location(request.getLocation())
      .build();

    userRepository.save(user);

    return userMapper.mapToUserDto(user);
  }

  public LoginResponse login(@NonNull LoginRequest request) {
    authenticationManager.authenticate(
      new UsernamePasswordAuthenticationToken(
        request.getUsername(),
        request.getPassword()
      )
    );

    UserEntity user = userRepository.findByUsername(request.getUsername())
      .orElseThrow(() -> new UsernameNotFoundException("User with username " + request.getUsername() + " not found"));

    String jwtToken = jwtService.generateToken(new UserDetailsImpl(user));

    LoginResponse response = LoginResponse.builder()
      .token(jwtToken)
      .build();

    return response;
  }
}
