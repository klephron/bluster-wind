package com.bluster.user.mapper;

import org.modelmapper.ModelMapper;
import com.bluster.user.model.dto.UserDTO;
import com.bluster.user.model.UserData;
import org.springframework.stereotype.Component;

@Component
public class UserMapper extends ModelMapper {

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
