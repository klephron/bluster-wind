package com.bluster.user.service;

import com.bluster.security.UserDetailsImpl;
import com.bluster.security.service.JwtService;
import com.bluster.user.exception.*;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.AccountTypeRepository;
import com.bluster.user.repository.UserRepository;
import com.bluster.user.service.api.AuthService;
import com.bluster.user.util.ValidationUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.lang.NonNull;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

    private final UserRepository userRepository;
    private final AccountTypeRepository accountTypeRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final AuthenticationManager authenticationManager;

    @Override
    @Transactional
    public UserData register(@NonNull UserData user) {

        if (userRepository.existsByUsernameOrPhone(user.getUsername(), user.getPhone())) {
            throw new UserAlreadyExistsException();
        }

        if(!ValidationUtils.validateUsername(user.getUsername())) throw new UsernameNotValidException();
        if(!ValidationUtils.validatePassword(user.getPassword())) throw new PasswordNotValidException();
        if(!ValidationUtils.validatePhone(user.getPhone())) throw new PhoneNotValidException();
        if(user.getFirstname() != null && !ValidationUtils.validateFirstname(user.getFirstname())) {
            throw new FirstnameNotValidException();
        }
        if(user.getLastname() != null && !ValidationUtils.validateLastname(user.getLastname())) {
            throw new LastnameNotValidException();
        }

        user.setAccountTypeId(accountTypeRepository.findById(2L).orElseThrow(AccountTypeNotFoundException::new));
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        return userRepository.save(user);
    }

    @Override
    @Transactional(readOnly = true)
    public String login(@NonNull UserData request) {

        UserData user = userRepository.findByUsername(request.getUsername())
            .orElseThrow(() -> new UserNotFoundException("User with username " + request.getUsername() + " not found"));

        authenticationManager.authenticate(
            new UsernamePasswordAuthenticationToken(
                request.getUsername(),
                request.getPassword()
            )
        );

        return jwtService.generateToken(new UserDetailsImpl(user));
    }
}
