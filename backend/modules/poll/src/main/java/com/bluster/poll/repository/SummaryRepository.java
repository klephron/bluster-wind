package com.bluster.poll.repository;

import com.bluster.poll.model.PollData;
import com.bluster.poll.model.SummaryData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface SummaryRepository extends JpaRepository<SummaryData, Long> {

    Optional<SummaryData> findByPollData(PollData pollData);
}
