package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.DiscussionApi;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.mapper.MappingDtoService;
import com.bluster.discussion.model.DiscussionEntity;
import com.bluster.discussion.service.DiscussionServiceService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class DiscussionController implements DiscussionApi {

  private final DiscussionServiceService discussionService;
  private final MappingDtoService mappingDtoService;

  @Override
  public ResponseEntity<DiscussionEntity> createDiscussionWithPoll(@RequestBody DiscussionDTO request) {
    return ResponseEntity.ok().body(discussionService.createDiscussionWithPoll(mappingDtoService.mapFromDiscussionDTO(request)));
  }
}
