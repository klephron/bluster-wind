package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.DiscussionApi;
import com.bluster.discussion.model.dto.DiscussionCreateDto;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.model.dto.ReactionsDTO;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.security.UserDetailsImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class DiscussionController implements DiscussionApi {

    private final DiscussionService discussionService;

    @Override
    public ResponseEntity<Void> createDiscussionWithPoll(@RequestBody DiscussionCreateDto request) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        discussionService.createDiscussionWithPoll(userId, request);
        return new ResponseEntity<>(HttpStatus.CREATED);
    }

    @Override
    public Page<DiscussionDTO> findByTag(@PathVariable String tagName, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        return discussionService.findByTag(tagName, pageable);
    }

    @Override
    public ResponseEntity<ReactionsDTO> react(Long discussionId, ReactionEnum reaction) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        return new ResponseEntity<>(discussionService.react(discussionId, userId, reaction), HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteDiscussion(Long discussionId) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        discussionService.deleteDiscussion(discussionId, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteTag(Long discussionId, TagDTO tag) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();
        discussionService.deleteTag(discussionId, tag, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

}
