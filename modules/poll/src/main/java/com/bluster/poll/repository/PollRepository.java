package com.bluster.poll.repository;

import com.bluster.poll.model.PollData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.OffsetDateTime;
import java.util.List;

@Repository
public interface PollRepository extends JpaRepository<PollData, Long> {
    List<PollData> findByExpirationDateBetween(OffsetDateTime now, OffsetDateTime futureDate);

    boolean existsByIdAndUserId(Long pollId, Long userId);
}
