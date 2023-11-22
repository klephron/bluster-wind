package com.bluster.discussion.repository;

import com.bluster.discussion.model.PollData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.OffsetDateTime;
import java.util.List;

@Repository
public interface PollRepository extends JpaRepository<PollData, Long> {
    List<PollData> findByExpirationDateBetween(OffsetDateTime now, OffsetDateTime futureDate);

    PollData findByDiscussionId(Long discussionId);
}
