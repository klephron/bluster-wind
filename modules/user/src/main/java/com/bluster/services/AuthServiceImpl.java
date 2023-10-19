package com.bluster.services;

import com.bluster.requests.LoginRequest;
import com.bluster.requests.RegisterRequest;
import com.bluster.responses.LoginResponse;
import com.bluster.security.UserAlreadyExistsException;
import com.bluster.security.UserDetailsImpl;
import com.bluster.security.services.JwtService;
import com.bluster.services.api.AuthServiceApi;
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
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthServiceApi {

  private final UserRepository userRepository;
  private final AccountTypeRepository accountTypeRepository;
  private final PasswordEncoder passwordEncoder;
  private final JwtService jwtService;
  private final AuthenticationManager authenticationManager;
  private final UserMapper userMapper;

  @Transactional
  public UserDTO register(@NonNull RegisterRequest request) {

    if(userRepository.existsByUsername(request.getUsername())) {
      throw new UserAlreadyExistsException();
    }

    var user = UserEntity.builder()
      .username(request.getUsername())
      .birthDate(Date.valueOf(request.getBirthDate()))
      .sex(SexEnum.fromString(request.getSex()))
      .password(passwordEncoder.encode(request.getPassword()))
      .accountTypeId(accountTypeRepository.findById(1L).get())
      .location(request.getLocation())
      .build();

    userRepository.save(user);

    return userMapper.mapFromEntityToUserDto(user);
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
