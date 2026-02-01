package com.bluster.discussion.repository;


import com.bluster.discussion.model.CommentReactionData;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.repository.keys.CommentReactionCompositeKey;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface CommentReactionRepository extends JpaRepository<CommentReactionData, CommentReactionCompositeKey> {

    boolean existsByCommentIdAndUserId(Long commentId, Long userId);

    boolean existsByCommentIdAndUserIdAndReaction(Long commentId, Long userId, ReactionEnum reaction);

    Optional<CommentReactionData> findByCommentIdAndUserId(Long commentId, Long userId);
}
