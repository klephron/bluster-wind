package com.bluster.discussion.repository;

import com.bluster.discussion.model.PollOptionData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface PollOptionRepository extends JpaRepository<PollOptionData, Long> {

    @Query("SELECT po FROM PollOptionData po JOIN po.poll p JOIN po.user u WHERE p.id = :pollId AND u.id = :userId")
    Optional<PollOptionData> findByPollIdAndUserId(@Param("pollId") Long pollId, @Param("userId") Long userId);
}
