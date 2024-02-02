package com.bluster.user.controller;

import com.bluster.user.controller.api.UserApi;
import com.bluster.user.controller.mapper.UserMapper;
import com.bluster.user.controller.model.AnotherUserDTO;
import com.bluster.user.controller.model.UpdateProfileDTO;
import com.bluster.user.controller.model.UserDTO;
import com.bluster.user.controller.service.UserAuthService;
import com.bluster.user.model.UserData;
import com.bluster.user.service.api.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@CrossOrigin
public class UserController implements UserApi {

    private final UserService userService;
    private final UserMapper userMapper;
    private final UserAuthService userAuthService;

    @Override
    public ResponseEntity<UserDTO> getProfile() {
        Long userId = userAuthService.getUserId();

        UserData userData = userService.getProfileById(userId);
        UserDTO userDTO = userMapper.mapFromUserData(userData);
        return new ResponseEntity<>(userDTO, HttpStatus.OK);
    }

    @Override
    public void followUser(@PathVariable Long followId) {
        Long userId = userAuthService.getUserId();

        userService.followUser(userId, followId);
    }

    @Override
    public void unfollowUser(@PathVariable Long followId) {
        Long userId = userAuthService.getUserId();

        userService.unfollowUser(userId, followId);
    }

    @Override
    public ResponseEntity<AnotherUserDTO> getAnotherProfileById(Long userId) {
        Long ownId = userAuthService.getUserId();
        UserData profile = userService.getProfileById(userId);

        Boolean isFollows = userService.isFollows(ownId, userId);
        Boolean isFollowed = userService.isFollowed(ownId, userId);

        return new ResponseEntity<>(userMapper.mapFromUserDataAnother(profile, isFollows, isFollowed), HttpStatus.OK);
    }

    @Override
    public ResponseEntity<AnotherUserDTO> getAnotherProfileByUsername(String username) {
        UserData profile = userService.getProfileByUsername(username);

        return new ResponseEntity<>(mapFromUserDataToAnotherUserDTO(profile), HttpStatus.OK);
    }

    @Override
    public Page<AnotherUserDTO> findByUsername(String username, int page, int size) {

        Pageable pageable = PageRequest.of(page, size);

        Page<UserData> resultOfSearch = userService.findByUsername(username, pageable);

        return resultOfSearch.map(this::mapFromUserDataToAnotherUserDTO);
    }

    @Override
    public Page<AnotherUserDTO> getFollowersByUserId(Long userId, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);

        return userService.getFollowersByUserId(userId, pageable).map(this::mapFromUserDataToAnotherUserDTO);
    }

    @Override
    public Page<AnotherUserDTO> getFollowingsByUserId(Long userId, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);

        return userService.getFollowingsByUserId(userId, pageable).map(this::mapFromUserDataToAnotherUserDTO);
    }

    private AnotherUserDTO mapFromUserDataToAnotherUserDTO(UserData userData) {
        Long ownId = userAuthService.getUserId();

        boolean followsYou = userService.isFollows(ownId, userData.getId());
        boolean isFollowed = userService.isFollowed(ownId, userData.getId());

        return userMapper.mapFromUserDataAnother(userData, followsYou, isFollowed);
    }

    @Override
    public void updateProfile(UpdateProfileDTO updateProfileDTO) {
        Long userId = userAuthService.getUserId();

        UserData userToUpdate = userMapper.mapFromUpdateProfileDTO(updateProfileDTO);

        if(updateProfileDTO.getAccountType() != null) {
            userToUpdate.setAccountTypeId(userService.getAccountTypeDataByName(updateProfileDTO.getAccountType()));
        }

        userService.updateProfile(userId, userToUpdate);
    }
}
