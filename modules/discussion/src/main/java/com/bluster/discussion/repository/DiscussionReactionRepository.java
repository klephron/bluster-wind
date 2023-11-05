package com.bluster.discussion.repository;

import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.repository.keys.DiscussionReactionCompositeKey;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface DiscussionReactionRepository extends JpaRepository<ReactionData, DiscussionReactionCompositeKey> {
    boolean existsByDiscussionIdAndUserId(Long discussionId, Long userId);

    boolean existsByDiscussionIdAndUserIdAndReaction(Long discussionId, Long userId, ReactionEnum reaction);

    Optional<ReactionData> findByDiscussionIdAndUserId(Long discussionId, Long userId);

}
