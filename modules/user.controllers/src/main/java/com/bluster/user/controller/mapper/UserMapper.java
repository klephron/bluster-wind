package com.bluster.user.controller.mapper;

import com.bluster.user.model.UserData;
import com.bluster.user.controller.model.UserDTO;
import org.springframework.stereotype.Component;

@Component
public class UserMapper {

  public UserDTO mapFromEntityToUserDto (UserData userData){
    return UserDTO.builder()
      .accountType(userData.getAccountTypeId().getName().toString())
      .sex(userData.getSex().getStringValue())
      .email(userData.getEmail())
      .phone(userData.getPhone())
      .birthDate(userData.getBirthDate().toString())
      .location(userData.getLocation())
      .username(userData.getUsername())
      .build();
  }
}
