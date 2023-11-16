package com.bluster.discussion.service.api;

import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.enums.ReactionEnum;

import java.util.List;
import java.util.Map;

public interface CommentService {

    CommentData addCommentToDiscussion(Long discussionId, CommentData comment, Long parentCommentId);

    Map<String, Long> reactToComment(Long commentId, Long userId, ReactionEnum reaction);

    List<CommentData> findByDiscussion(DiscussionData discussionData);
}
