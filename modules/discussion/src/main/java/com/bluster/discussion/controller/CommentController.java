package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.CommentApi;
import com.bluster.discussion.model.dto.CommentDTO;
import com.bluster.discussion.model.dto.ReactionsDTO;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.security.UserDetailsImpl;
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

    @Override
    public CommentDTO addComment(Long discussionId, CommentDTO commentRequest) {
        return commentService.addCommentToDiscussion(discussionId, commentRequest);
    }

    @Override
    public ResponseEntity<ReactionsDTO> react(Long commentId, ReactionEnum reaction) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        return new ResponseEntity<>(commentService.react(commentId, userId, reaction), HttpStatus.OK);
    }
}
