package com.bluster.discussion.service.api;

import com.bluster.discussion.model.CommentReactionData;
import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.dto.ReactionsDTO;

public interface ReactionService {

    ReactionsDTO reactDiscussion(ReactionData reactionData);

    ReactionsDTO reactComment(CommentReactionData commentReactionData);

}
