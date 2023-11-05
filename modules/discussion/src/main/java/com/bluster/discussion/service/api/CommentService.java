package com.bluster.discussion.service.api;

import com.bluster.discussion.model.dto.CommentDTO;
import com.bluster.discussion.model.dto.ReactionsDTO;
import com.bluster.discussion.model.enums.ReactionEnum;

public interface CommentService {

    CommentDTO addCommentToDiscussion(Long discussionId, CommentDTO commentRequest);

    ReactionsDTO react(Long commentId, Long userId, ReactionEnum reaction);
}
