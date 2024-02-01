package com.bluster.discussion.repository;

import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.DiscussionData;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CommentRepository extends JpaRepository<CommentData, Long> {
    Page<CommentData> findByDiscussion(Pageable pageable, DiscussionData discussionData);
    List<CommentData> findByDiscussion(DiscussionData discussionData);
}
