package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.CommentApi;
import com.bluster.discussion.controller.mapper.ReactionsMapper;
import com.bluster.discussion.controller.model.CommentDTO;
import com.bluster.discussion.controller.model.ReactionsDTO;
import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.model.enums.StatusEnum;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.security.UserDetailsImpl;
import com.bluster.user.model.UserData;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class CommentController implements CommentApi {

    private final CommentService commentService;
    private final ReactionsMapper reactionsMapper;

    @Override
    public ResponseEntity<CommentDTO> addComment(Long discussionId, CommentDTO commentRequest) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        UserData user = userDetails.getUser();

        CommentData comment = CommentData.builder()
            .text(commentRequest.getText())
            .user(user)
            .status(StatusEnum.ACTIVE)
            .build();

        CommentData savedComment = commentService
            .addCommentToDiscussion(discussionId, comment, commentRequest.getParentCommentId());

        var savedCommentDto = CommentDTO.builder()
            .id(savedComment.getId())
            .text(savedComment.getText())
            .countLikes(0L)
            .countDislikes(0L)
            .build();

        if(savedComment.getParentComment() != null) {
            savedCommentDto.setParentCommentId(savedComment.getParentComment().getId());
        }

        return new ResponseEntity<>(savedCommentDto, HttpStatus.OK);
    }

    @Override
    public ResponseEntity<ReactionsDTO> react(Long commentId, ReactionEnum reaction) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        ReactionsDTO reactionsDTO = reactionsMapper.mapToDTO(commentService.react(commentId, userId, reaction));
        return new ResponseEntity<>(reactionsDTO, HttpStatus.OK);
    }
}
