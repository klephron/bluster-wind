package com.bluster.discussion.repository;

import com.bluster.discussion.model.CommentData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CommentRepository extends JpaRepository<CommentData, Long> {
}
