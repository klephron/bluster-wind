package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.CommentApi;
import com.bluster.discussion.model.dto.CommentDTO;
import com.bluster.discussion.service.api.CommentService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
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
}
