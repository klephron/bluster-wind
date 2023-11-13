package com.bluster.discussion.service.api;

import com.bluster.discussion.model.CommentReactionData;
import com.bluster.discussion.model.ReactionData;

import java.util.Map;

public interface ReactionService {

    Map<String, Long> reactDiscussion(ReactionData reactionData);

    Map<String, Long> reactComment(CommentReactionData commentReactionData);

}
