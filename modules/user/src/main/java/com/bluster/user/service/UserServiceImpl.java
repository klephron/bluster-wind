package com.bluster.user.service;

import com.bluster.user.exception.*;
import com.bluster.user.model.FolloweringData;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.FolloweringRepository;
import com.bluster.user.repository.UserRepository;
import com.bluster.user.service.api.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Date;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final FolloweringRepository followeringRepository;

    @Override
    @Transactional(readOnly = true)
    public UserData getProfileById(Long userId) {
        return userRepository.findById(userId)
            .orElseThrow(() -> new UserNotFoundException(userId));
    }

    @Override
    public UserData getProfileByUsername(String username) {
        return userRepository.findByUsername(username)
            .orElseThrow(() -> new UserNotFoundException("User with username " + username + " not found"));
    }

    @Override
    @Transactional
    public void followUser(Long userId, Long followId) {

        if (userId.equals(followId)) {
            throw new IdenticalIdException();
        }

        UserData user = userRepository.findById(userId)
            .orElseThrow(() -> new UserNotFoundException(userId));
        UserData follow = userRepository.findById(followId)
            .orElseThrow(() -> new UserNotFoundException(userId));

        if (user.getFollowings().stream().anyMatch(f -> f.getFollowing().getId().equals(followId))) {
            throw new AlreadyFollowingException(userId, followId);
        }
        FolloweringData followeringData = FolloweringData.builder()
            .id(new FolloweringData.FolloweringPK(userId, followId))
            .following(follow)
            .follower(user)
            .start(new Date(System.currentTimeMillis()))
            .build();

        followeringRepository.save(followeringData);
    }

    @Override
    @Transactional
    public void unfollowUser(Long userId, Long followId) {

        if (userId.equals(followId)) {
            throw new IdenticalIdException();
        }

        UserData user = userRepository.findById(userId).orElseThrow(() -> new UserNotFoundException(userId));
        UserData follow = userRepository.findById(followId).orElseThrow(() -> new UserNotFoundException(userId));

        if (!user.getFollowings().stream().anyMatch(f -> f.getFollowing().getId().equals(followId))) {
            throw new NotFollowingException(userId, followId);
        }

        FolloweringData followeringData = followeringRepository.findById(new FolloweringData.FolloweringPK(userId, followId))
            .orElseThrow(() -> new IllegalArgumentException("Cannot find follow record"));
        followeringRepository.delete(followeringData);
    }

    @Override
    @Transactional(readOnly = true)
    public Boolean isFollows(Long userId, Long anotherUserId) {
        return followeringRepository.existsByFollowerIdAndFollowingId(anotherUserId, userId);
    }

    @Override
    @Transactional(readOnly = true)
    public Boolean isFollowed(Long userId, Long anotherUserId) {
        return followeringRepository.existsByFollowerIdAndFollowingId(userId, anotherUserId);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<UserData> findByUsername(String username, Pageable pageable) {
        return userRepository.searchAllByUsername(username, pageable);
    }

    @Override
    public Page<UserData> getFollowersByUserId(Long userId, Pageable pageable) {
        if(!userRepository.existsById(userId)) throw new UserNotFoundException(userId);

        return followeringRepository.findAllByFollowingId(userId, pageable).map(FolloweringData::getFollower);
    }

    @Override
    public Page<UserData> getFollowingsByUserId(Long userId, Pageable pageable) {
        if(!userRepository.existsById(userId)) throw new UserNotFoundException(userId);

        return followeringRepository.findAllByFollowerId(userId, pageable).map(FolloweringData::getFollowing);
    }
}
