package com.bluster.discussion.controller;

import com.bluster.discussion.dto.DiscussionRequest;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.service.DiscussionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/discussion")
public class DiscussionController {

  private final DiscussionService discussionService;

  @PostMapping("/create")
  public ResponseEntity<?> createDiscussionWithPoll(
    @RequestBody DiscussionRequest request) {

    try {
      DiscussionData discussion = discussionService.createDiscussionWithPoll(request);
      return ResponseEntity.ok().body(discussion);
    } catch (Exception e) {
      return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
    }
  }
}
