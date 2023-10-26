package com.bluster.user.service;

import com.bluster.security.UserAlreadyExistsException;
import com.bluster.security.UserDetailsImpl;
import com.bluster.security.service.JwtService;
import com.bluster.user.mapper.UserMapper;
import com.bluster.user.model.Sex;
import com.bluster.user.model.UserData;
import com.bluster.user.model.dto.UserDTO;
import com.bluster.user.repository.AccountTypeRepository;
import com.bluster.user.repository.UserRepository;
import com.bluster.user.request.LoginRequest;
import com.bluster.user.request.RegisterRequest;
import com.bluster.user.response.LoginResponse;
import com.bluster.user.service.api.AuthServiceApi;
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

        if (userRepository.existsByUsernameOrPhone(request.getUsername(), request.getPhone())) {
            throw new UserAlreadyExistsException();
        }

        var user = UserData.builder()
            .username(request.getUsername())
            .phone(request.getPhone())
            .birthDate(Date.valueOf(request.getBirthDate()))
            .sex(Sex.fromString(request.getSex()))
            .password(passwordEncoder.encode(request.getPassword()))
            .accountTypeId(accountTypeRepository.findById(2L).get())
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

        UserData user = userRepository.findByUsername(request.getUsername())
            .orElseThrow(() -> new UsernameNotFoundException("User with username " + request.getUsername() + " not found"));

        String jwtToken = jwtService.generateToken(new UserDetailsImpl(user));

        LoginResponse response = LoginResponse.builder()
            .token(jwtToken)
            .build();

        return response;
    }
}
