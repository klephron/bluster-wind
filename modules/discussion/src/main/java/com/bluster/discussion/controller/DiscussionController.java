package com.bluster.discussion.controller;

import com.bluster.discussion.dto.DiscussionRequest;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.service.DiscussionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/discussion")
public class DiscussionController {

  private final DiscussionService discussionService;

  @PostMapping("/create")
  public ResponseEntity<DiscussionData> createDiscussionWithPoll(@RequestBody DiscussionRequest request) {

    DiscussionData discussion = discussionService.createDiscussionWithPoll(request);
    return ResponseEntity.ok().body(discussion);
  }
}
