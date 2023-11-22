package com.bluster.discussion.repository;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollPageData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Set;

@Repository
public interface PollPageRepository extends JpaRepository<PollPageData, Long> {
    List<PollPageData> findByPollData(PollData pollData);
}
