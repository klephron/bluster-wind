package com.bluster.user.service.api;

import com.bluster.user.model.AccountTypeData;
import com.bluster.user.model.UserData;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface UserService {

    UserData getProfileById(Long userId);

    UserData getProfileByUsername(String username);

    void followUser(Long userId, Long followId);

    void unfollowUser(Long userId, Long followId);

    Boolean isFollows(Long userId, Long anotherUserId);

    Boolean isFollowed(Long userId, Long anotherUserId);

    UserData findById(Long userId);

    Page<UserData> findByUsername(String username, Pageable pageable);

    void updateProfile(Long userId, UserData newData);

    AccountTypeData getAccountTypeDataByName(String accountTypeName);

    Page<UserData> getFollowersByUserId(Long userId, Pageable pageable);

    Page<UserData> getFollowingsByUserId(Long userId, Pageable pageable);

}
