package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.CommentApi;
import com.bluster.discussion.controller.mapper.CommentMapper;
import com.bluster.discussion.controller.mapper.ReactionsMapper;
import com.bluster.discussion.controller.model.CommentCreateDTO;
import com.bluster.discussion.controller.model.CommentDTO;
import com.bluster.discussion.controller.model.ReactionsDTO;
import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.model.enums.StatusEnum;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.security.UserDetailsImpl;
import com.bluster.user.controller.service.UserAuthService;
import com.bluster.user.model.UserData;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.support.PageableExecutionUtils;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class CommentController implements CommentApi {

    private final CommentService commentService;
    private final UserAuthService userAuthService;
    private final DiscussionService discussionService;
    private final ReactionsMapper reactionsMapper;
    private final CommentMapper commentMapper;

    @Override
    public ResponseEntity<CommentDTO> addComment(Long discussionId, CommentCreateDTO commentRequest) {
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
        Long userId = userAuthService.getUserId();

        ReactionsDTO reactionsDTO = reactionsMapper.mapToDTO(commentService.reactToComment(commentId, userId, reaction));
        return new ResponseEntity<>(reactionsDTO, HttpStatus.OK);
    }

    @Override
    public Page<CommentDTO> getByDiscussion(Long discussionId, int page, int countOnPage) {
        List<CommentData> commentData = commentService.findByDiscussion(discussionService.findById(discussionId));
        Pageable pageable = PageRequest.of(page, countOnPage);
        return PageableExecutionUtils.getPage(commentData, pageable, commentData::size).map(commentMapper::mapFromCommentData);
    }
}
