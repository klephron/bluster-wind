package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.DiscussionApi;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.mapper.DiscussionMapper;
import com.bluster.discussion.model.DiscussionEntity;
import com.bluster.discussion.service.DiscussionServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class DiscussionController implements DiscussionApi {

    private final DiscussionServiceImpl discussionService;

    @Override
    public ResponseEntity<Void> createDiscussionWithPoll(@RequestBody DiscussionDTO request) {
        discussionService.createDiscussionWithPoll(request);
        return new ResponseEntity<>(HttpStatus.CREATED);
    }
}
