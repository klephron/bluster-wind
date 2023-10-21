package com.bluster.discussion.repository;

import com.bluster.discussion.model.PollOptionData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PollOptionRepository extends JpaRepository<PollOptionData, Long> {
}
