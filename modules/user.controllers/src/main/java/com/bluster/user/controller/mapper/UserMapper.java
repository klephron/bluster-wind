package com.bluster.user.controller.mapper;

import com.bluster.user.controller.model.AnotherUserDTO;
import com.bluster.user.controller.model.UpdateProfileDTO;
import com.bluster.user.controller.model.UserDTO;
import com.bluster.user.controller.service.UserAuthService;
import com.bluster.user.model.UserData;
import com.bluster.user.request.LoginRequest;
import com.bluster.user.request.RegisterRequest;
import org.modelmapper.ModelMapper;
import org.modelmapper.PropertyMap;
import org.springframework.stereotype.Component;

import java.util.HashSet;
import java.util.Objects;

@Component
public class UserMapper extends ModelMapper {

    private final UserAuthService userAuthService;

    public UserMapper(UserAuthService userAuthService) {
        this.userAuthService = userAuthService;

        this.addMappings(new PropertyMap<RegisterRequest, UserData>() {
            @Override
            protected void configure() {
                map().setFollowings(new HashSet<>());
                map().setFollowers(new HashSet<>());
            }
        });

        this.addMappings(new PropertyMap<UserData, UserDTO>() {
            @Override
            protected void configure() {
                skip(destination.getFollowers());
                skip(destination.getFollowings());
            }
        });

        this.addMappings(new PropertyMap<UserData, AnotherUserDTO>() {
            @Override
            protected void configure() {
                skip(destination.getFollowers());
                skip(destination.getFollowings());
            }
        });
    }

    public UserDTO mapFromUserData(UserData userData){

        UserDTO userDTO = map(userData, UserDTO.class);
        userDTO.setAccountType(userData.getAccountTypeId().getName().toString());
        userDTO.setFollowings((long) userData.getFollowings().size());
        userDTO.setFollowers((long) userData.getFollowers().size());

        return userDTO;
    }

    public AnotherUserDTO mapFromUserDataAnother(UserData userData, Boolean followsYou, Boolean isFollowed) {

        AnotherUserDTO anotherUserDTO = map(userData, AnotherUserDTO.class);
        anotherUserDTO.setFollowed(isFollowed);
        anotherUserDTO.setFollowsYou(followsYou);
        anotherUserDTO.setAccountType(userData.getAccountTypeId().getName().toString());
        anotherUserDTO.setFollowings((long) userData.getFollowings().size());
        anotherUserDTO.setFollowers((long) userData.getFollowers().size());

        if (anotherUserDTO.getId().equals(userAuthService.getUserId())) {
            anotherUserDTO.setMine(true);
        }

        return anotherUserDTO;
    }

    public UserData mapFromUserDTO(UserDTO userDTO) {
        return map(userDTO, UserData.class);
  }

    public UserData mapFromRegisterRequest(RegisterRequest registerRequest) {
        return map(registerRequest, UserData.class);
    }

    public UserData mapFromLoginRequest(LoginRequest loginRequest) {
        return map(loginRequest, UserData.class);
    }

    public UserData mapFromUpdateProfileDTO(UpdateProfileDTO updateProfileDTO) {
        return map(updateProfileDTO, UserData.class);
    }
}
