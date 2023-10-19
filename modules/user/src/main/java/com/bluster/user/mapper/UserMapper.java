package com.bluster.user.mapper;

import org.modelmapper.ModelMapper;
import com.bluster.user.DTO.UserDTO;
import com.bluster.user.model.UserEntity;
import org.springframework.stereotype.Component;

@Component
public class UserMapper extends ModelMapper {

  public UserDTO mapToUserDto(UserEntity userEntity) {
    return map(userEntity, UserDTO.class);
  }

  public UserEntity mapFromUserDto(UserDTO userDTO) {
    return map(userDTO, UserEntity.class);
  }
}
