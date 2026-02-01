package com.bluster.discussion.service.api;

import com.bluster.discussion.model.CommentReactionData;
import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.dto.api.ReactionCounters;

public interface ReactionService {

    ReactionCounters reactDiscussion(ReactionData reactionData);

    ReactionCounters reactComment(CommentReactionData commentReactionData);
}
