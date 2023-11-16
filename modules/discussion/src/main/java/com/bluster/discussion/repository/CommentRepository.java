package com.bluster.discussion.repository;

import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.DiscussionData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CommentRepository extends JpaRepository<CommentData, Long> {
    List<CommentData> findByDiscussion(DiscussionData discussionData);
}
