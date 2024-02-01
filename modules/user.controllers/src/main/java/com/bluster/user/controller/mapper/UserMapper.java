package com.bluster.user.controller.mapper;

import com.bluster.user.controller.model.AnotherUserDTO;
import com.bluster.user.controller.model.UserDTO;
import com.bluster.user.model.UserData;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

@Component
public class UserMapper extends ModelMapper {

    public UserDTO mapFromUserData(UserData userData){
        return UserDTO.builder()
            .id(userData.getId())
            .accountType(userData.getAccountTypeId().getName().toString())
            .sex(userData.getSex())
            .email(userData.getEmail())
            .phone(userData.getPhone())
            .birthDate(userData.getBirthDate())
            .location(userData.getLocation())
            .followings((long) userData.getFollowings().size())
            .followers((long) userData.getFollowers().size())
            .username(userData.getUsername())
            .firstname(userData.getFirstname())
            .lastname(userData.getLastname())
            .aboutMe(userData.getAboutMe())
            .build();
  }

  public AnotherUserDTO mapFromUserDataAnother(UserData userData, Boolean followsYou, Boolean isFollowed) {
      return AnotherUserDTO.builder()
          .id(userData.getId())
          .accountType(userData.getAccountTypeId().getName().toString())
          .sex(userData.getSex())
          .email(userData.getEmail())
          .phone(userData.getPhone())
          .birthDate(userData.getBirthDate().toString())
          .location(userData.getLocation())
          .followings((long) userData.getFollowings().size())
          .followers((long) userData.getFollowers().size())
          .followsYou(followsYou)
          .isFollowed(isFollowed)
          .username(userData.getUsername())
          .firstname(userData.getFirstname())
          .lastname(userData.getLastname())
          .aboutMe(userData.getAboutMe())
          .build();
  }
}
