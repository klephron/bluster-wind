package com.bluster.user.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bluster.user.model.AccountTypeData;

public interface AccountTypeRepository extends JpaRepository<AccountTypeData, Long> {

}
