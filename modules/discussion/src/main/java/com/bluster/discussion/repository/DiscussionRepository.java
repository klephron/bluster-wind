package com.bluster.discussion.repository;

import com.bluster.discussion.model.DiscussionData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DiscussionRepository extends JpaRepository<DiscussionData, Long> {
}
