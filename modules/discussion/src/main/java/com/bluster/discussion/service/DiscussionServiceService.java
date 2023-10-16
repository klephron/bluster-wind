package com.bluster.discussion.service;

import com.bluster.discussion.model.DiscussionEntity;
import com.bluster.discussion.model.PollEntity;
import com.bluster.discussion.model.PollOptionEntity;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.api.DiscussionServiceApi;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
@RequiredArgsConstructor
public class DiscussionServiceService implements DiscussionServiceApi {

  private final DiscussionRepository discussionRepository;
  private final PollService pollService;
  private final TagService tagService;


  @Override
  public DiscussionEntity createDiscussionWithPoll(DiscussionData data) {
    DiscussionEntity discussionEntity = DiscussionEntity.builder()
      .title(data.getDiscussionTitle())
      .text(data.getDiscussionText())
      .build();

    PollEntity pollEntity = PollEntity.builder()
      .title(data.getPollTitle())
      .discussion(discussionEntity)
      .build();

    data.getPollOptionEntities().forEach(optionTitle -> {
      PollOptionEntity pollOptionEntity = PollOptionEntity.builder()
        .title(optionTitle.getTitle())
        .poll(pollEntity)
        .build();
      pollEntity.getPollOptionEntities().add(pollOptionEntity);
    });

    assert discussionEntity.getTags() != null;
    discussionEntity.getTags().addAll(data.getTags().stream()
      .map(tagService::findByTitle)
      .toList());

    discussionEntity.setPoll(pollEntity);
    pollService.savePoll(pollEntity);

    return discussionRepository.save(discussionEntity);
  }
}
