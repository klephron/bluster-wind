package com.bluster.discussion.service.api;

import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.dto.api.ReactionCounters;
import com.bluster.discussion.model.enums.ReactionEnum;

import java.util.List;

public interface DiscussionReactionService {

    List<ReactionData> getReactions(Long discussionId, ReactionEnum reaction);

    ReactionCounters react(Long discussionId, Long userId, ReactionEnum reaction);
}
