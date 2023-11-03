package com.bluster.discussion.service;

import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.CommentDTO;
import com.bluster.discussion.model.enums.StatusEnum;
import com.bluster.discussion.repository.CommentRepository;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.user.model.UserData;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.NoSuchElementException;

@Service
@RequiredArgsConstructor
public class CommentServiceImpl implements CommentService {

    private final CommentRepository commentRepository;
    private final DiscussionRepository discussionRepository;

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
        return commentDTO;
    }
}
