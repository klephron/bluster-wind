package com.bluster.user.service.api;

import com.bluster.user.model.UserData;

public interface UserService {

    UserData getProfile(Long userId);

    void followUser(Long userId, Long followId);

    void unfollowUser(Long userId, Long followId);

    Boolean isFollows(Long userId, Long anotherUserId);

    Boolean isFollowed(Long userId, Long anotherUserId);


}
