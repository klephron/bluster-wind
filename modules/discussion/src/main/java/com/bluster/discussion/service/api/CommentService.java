package com.bluster.discussion.service.api;

import com.bluster.discussion.model.dto.CommentDTO;

public interface CommentService {

    CommentDTO addCommentToDiscussion(Long discussionId, CommentDTO commentRequest);
}
