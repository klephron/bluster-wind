package com.bluster.user.service;

import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import com.bluster.user.service.api.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;

    @Override
    @Transactional(readOnly = true)
    public UserData getProfile(Long userId) {
        return userRepository.findById(userId).orElseThrow(() -> new UserNotFoundException(userId));
    }
}
