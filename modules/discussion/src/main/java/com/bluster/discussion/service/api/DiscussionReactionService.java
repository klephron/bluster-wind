package com.bluster.discussion.service.api;

import com.bluster.discussion.model.ReactionData;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface DiscussionReactionService {

    List<ReactionData> findReactionsByDiscussionIdAndUpvote(@Param("discussionId") Long discussionId);
}
