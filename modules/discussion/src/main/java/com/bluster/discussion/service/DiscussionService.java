package com.bluster.discussion.service;

import com.bluster.discussion.dto.DiscussionRequest;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOption;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.repository.DiscussionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;
import java.util.Set;

@Service
@Transactional
@RequiredArgsConstructor
public class DiscussionService {

  private final DiscussionRepository discussionRepository;
  private final PollService pollService;
  private final TagService tagService;


  public DiscussionData createDiscussionWithPoll(DiscussionRequest request) {
    DiscussionData discussionData = new DiscussionData();
    discussionData.setTitle(request.getDiscussionTitle());
    discussionData.setText(request.getDiscussionText());

    PollData pollData = new PollData();
    pollData.setTitle(request.getPollTitle());
    pollData.setDiscussion(discussionData);

    for (String optionTitle : request.getPollOptions()) {
      PollOption pollOption = new PollOption();
      pollOption.setTitle(optionTitle);
      pollOption.setPoll(pollData);
      pollData.getPollOptions().add(pollOption);
    }

    for (String tagTitle : request.getTags()) {
      TagData tagData = tagService.findByTitle(tagTitle);
      discussionData.getTags().add(tagData);
    }
    discussionData.setPoll(pollData);
    pollService.savePoll(pollData);

    return discussionRepository.save(discussionData);
  }
}
