package com.bluster.discussion.service;

import com.bluster.discussion.model.dto.api.ReactionCounters;
import com.bluster.discussion.repository.CommentRepository;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.exception.CommentNotFoundException;
import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.CommentReactionData;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.discussion.service.api.ReactionCacheService;
import com.bluster.discussion.service.api.ReactionService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.repository.UserRepository;
import com.bluster.user.model.UserData;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CommentServiceImpl implements CommentService {

    private final CommentRepository commentRepository;
    private final UserRepository userRepository;
    private final DiscussionRepository discussionRepository;
    private final ReactionService reactionService;
    private final ReactionCacheService reactionCacheService;

    @Override
    @Transactional
    public CommentData addCommentToDiscussion(Long discussionId, CommentData comment, Long parentCommentId) {
        DiscussionData discussion = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        comment.setDiscussion(discussion);

        if (parentCommentId != null) {
            CommentData parentComment = commentRepository.findById(parentCommentId)
                .orElseThrow(() -> new CommentNotFoundException(parentCommentId));
            comment.setParentComment(parentComment);
        }

        comment = commentRepository.save(comment);
        reactionCacheService.createCounters(ReactableEnum.COMMENT, comment.getId());
        return comment;
    }

    @Override
    @Transactional
    public ReactionCounters reactToComment(Long commentId, Long userId, ReactionEnum reaction) {
        CommentData commentData = commentRepository.findById(commentId)
            .orElseThrow(() -> new CommentNotFoundException(commentId));

        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);

        CommentReactionData commentReactionData = CommentReactionData.builder()
            .comment(commentData)
            .user(user)
            .reaction(reaction)
            .build();

        return reactionService.reactComment(commentReactionData);
    }

    @Override
    @Transactional
    public List<CommentData> findByDiscussion(DiscussionData discussionData) {
        return commentRepository.findByDiscussion(discussionData);
    }
}
