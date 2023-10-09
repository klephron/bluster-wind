package com.bluster.user.repository;

import java.sql.Date;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ContextConfiguration;

import com.bluster.user.TestConfiguration;
import com.bluster.user.model.AccountType;
import com.bluster.user.model.AccountTypeEntity;
import com.bluster.user.model.UserEntity;

/**
 * UserRepositoryTest
 */
@SpringBootTest
@ContextConfiguration(classes = TestConfiguration.class)
public class UserRepositoryTest {

  @Autowired
  private UserRepository userRepository;

  @Autowired
  private AccountTypeRepository accountTypeRepository;

  @Test
  public void test() {
    var accountType = AccountTypeEntity.builder()
      .name(AccountType.PUBLIC.name())
      .build();

    accountTypeRepository.save(accountType);

    var userEntity = UserEntity.builder()
      .username("alex")
      .password("alex2")
      .email("alex3")
      .location("alex4")
      .birthDate(new Date(12313))
      .accountTypeId(accountType)
      .build();

    userRepository.save(userEntity);
  }

}
