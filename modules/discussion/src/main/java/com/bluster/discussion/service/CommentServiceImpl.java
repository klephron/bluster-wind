package com.bluster.discussion.service;

import com.bluster.discussion.exception.CommentNotFoundException;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.CommentReactionData;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.CommentDTO;
import com.bluster.discussion.model.dto.ReactionsDTO;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.model.enums.StatusEnum;
import com.bluster.discussion.repository.CommentRepository;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.discussion.service.api.ReactionCacheService;
import com.bluster.discussion.service.api.ReactionService;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class CommentServiceImpl implements CommentService {

    private final CommentRepository commentRepository;
    private final DiscussionRepository discussionRepository;
    private final ReactionService reactionService;
    private final ReactionCacheService reactionCacheService;
    private final UserRepository userRepository;

    @Override
    @Transactional
    public CommentDTO addCommentToDiscussion(Long discussionId, CommentDTO commentDTO) {
        DiscussionData discussion = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new EntityNotFoundException("Discussion not found with id: " + discussionId));

        UserData user = discussionRepository.findUserByDiscussion(discussion);

        CommentData comment = CommentData.builder()
            .text(commentDTO.getText())
            .user(user)
            .discussion(discussion)
            .status(StatusEnum.ACTIVE)
            .build();

        if (commentDTO.getParentCommentId() != null) {
            CommentData parentComment = commentRepository.findById(commentDTO.getParentCommentId())
                .orElseThrow(() -> new EntityNotFoundException("Parent comment not found with id: " + commentDTO.getParentCommentId()));
            comment.setParentComment(parentComment);
        }

        comment = commentRepository.save(comment);
        commentDTO.setId(comment.getId());
        reactionCacheService.createCounters(ReactableEnum.COMMENT, comment.getId());
        commentDTO.setCountLikes(0L);
        commentDTO.setCountDislikes(0L);
        return commentDTO;
    }

    @Override
    @Transactional
    public ReactionsDTO react(Long commentId, Long userId, ReactionEnum reaction) {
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
}
