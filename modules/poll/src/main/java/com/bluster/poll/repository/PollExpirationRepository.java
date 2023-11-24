package com.bluster.poll.repository;

import com.bluster.poll.model.PollExpirationData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PollExpirationRepository extends JpaRepository<PollExpirationData, Long> {
}
