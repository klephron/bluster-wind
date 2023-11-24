package com.bluster.poll.repository;

import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollPageData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PollPageRepository extends JpaRepository<PollPageData, Long> {
    List<PollPageData> findByPollData(PollData pollData);
}
