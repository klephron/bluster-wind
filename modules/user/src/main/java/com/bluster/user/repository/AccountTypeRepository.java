package com.bluster.user.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bluster.user.model.AccountTypeEntity;

public interface AccountTypeRepository extends JpaRepository<AccountTypeEntity, Long> {

}
