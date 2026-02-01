package com.bluster.user.repository;

import com.bluster.user.model.UserData;
import lombok.NonNull;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<UserData, Long> {

    Optional<UserData> findByUsername(String username);

    @NonNull Optional<UserData> findById(@NonNull Long id);

    boolean existsByUsernameOrPhone(String username, String phone);

    @Query(value = "SELECT * FROM \"user\" WHERE to_tsvector(username) @@ plainto_tsquery(?1)", nativeQuery = true)
    Page<UserData> searchAllByUsername(String username, Pageable pageable);

    boolean existsByPhone(String phone);
}
