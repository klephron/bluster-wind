package com.bluster.user.mapper;

import org.modelmapper.ModelMapper;
import com.bluster.user.DTO.UserDTO;
import com.bluster.user.model.UserEntity;
import org.springframework.stereotype.Component;

@Component
public class UserMapper extends ModelMapper {

  public UserDTO mapFromEntityToUserDto (UserEntity userEntity){
    return UserDTO.builder()
      .accountType(userEntity.getAccountTypeId().getName().toString())
      .sex(userEntity.getSex().getStringValue())
      .email(userEntity.getEmail())
      .phone(userEntity.getPhone())
      .birthDate(userEntity.getBirthDate().toString())
      .location(userEntity.getLocation())
      .username(userEntity.getUsername())
      .build();
  }
}
