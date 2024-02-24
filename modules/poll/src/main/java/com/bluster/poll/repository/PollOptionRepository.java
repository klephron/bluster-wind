package com.bluster.poll.repository;

import com.bluster.poll.model.PollOptionData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PollOptionRepository extends JpaRepository<PollOptionData, Long> {

    @Query("SELECT po FROM PollOptionData po JOIN po.poll p JOIN po.user u WHERE p.id = :pollId AND u.id = :userId")
    List<Optional<PollOptionData>> findByPollIdAndUserId(@Param("pollId") Long pollId, @Param("userId") Long userId);
}
