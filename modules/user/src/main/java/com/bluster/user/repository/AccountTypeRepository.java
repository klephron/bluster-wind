package com.bluster.user.repository;

import com.bluster.user.model.AccountType;
import org.springframework.data.jpa.repository.JpaRepository;

import com.bluster.user.model.AccountTypeData;

import java.util.Optional;

public interface AccountTypeRepository extends JpaRepository<AccountTypeData, Long> {

    Optional<AccountTypeData> findByName(AccountType accountTypeName);
}
