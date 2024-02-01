package com.bluster.discussion.service.api;

import com.bluster.discussion.model.dto.api.ReactionCounters;
import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.enums.ReactionEnum;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface CommentService {

    CommentData addCommentToDiscussion(Long discussionId, CommentData comment, Long parentCommentId);

    ReactionCounters reactToComment(Long commentId, Long userId, ReactionEnum reaction);

    Page<CommentData> findByDiscussionPage(DiscussionData discussionData, Pageable pageable);

    List<CommentData> findByDiscussionList(DiscussionData discussionData);
}
