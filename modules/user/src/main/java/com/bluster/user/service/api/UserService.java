package com.bluster.user.service.api;

import com.bluster.user.model.UserData;

public interface UserService {

    UserData getProfileById(Long userId);

    UserData getProfileByUsername(String username);

    void followUser(Long userId, Long followId);

    void unfollowUser(Long userId, Long followId);

    Boolean isFollows(Long userId, Long anotherUserId);

    Boolean isFollowed(Long userId, Long anotherUserId);


}
