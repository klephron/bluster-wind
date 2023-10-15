package com.bluster.discussion.controller.api;

import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.model.DiscussionEntity;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

@RequestMapping("/api/v1/discussion")
public interface DiscussionApi {

  @PostMapping("/create")
  ResponseEntity<DiscussionEntity> createDiscussionWithPoll(@RequestBody DiscussionDTO request);
}
