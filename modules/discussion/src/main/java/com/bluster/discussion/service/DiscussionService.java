package com.bluster.discussion.service;

import com.bluster.discussion.dto.DiscussionRequest;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOption;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.repository.TagRepository;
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
    DiscussionData discussion = new DiscussionData();
    discussion.setTitle(request.getDiscussionTitle());
    discussion.setText(request.getDiscussionText());

    PollData poll = new PollData();
    poll.setTitle(request.getPollTitle());

    Set<PollOption> pollOptions = new HashSet<>();
    for (String pollOptionTitle : request.getPollOptions()) {
      PollOption pollOption = new PollOption();
      pollOption.setTitle(pollOptionTitle);

      pollOptions.add(pollOption);
    }

    poll.setPollOptions(pollOptions);
    poll.setDiscussion(discussion);
    discussion.setPoll(poll);

    discussionRepository.save(discussion);
    pollService.savePoll(poll);

    for (String tagTitle : request.getTags()) {
      TagData tag = new TagData();
      tag.setTitle(tagTitle);

      tagService.saveTag(tag);
      discussion.getTags().add(tag);
    }

    discussionRepository.save(discussion);

    return discussion;
  }
}
