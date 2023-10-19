package com.bluster.discussion.service;

import com.bluster.discussion.mapper.PollOptionMapper;
import com.bluster.discussion.model.*;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.model.dto.PollOptionDTO;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.repository.PollOptionRepository;
import com.bluster.discussion.service.api.DiscussionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;

@Service
@Transactional
@RequiredArgsConstructor
public class DiscussionServiceImpl implements DiscussionService {

    private final DiscussionRepository discussionRepository;
    private final PollServiceImpl pollService;
    private final TagServiceImpl tagService;
    private final PollOptionRepository pollOptionRepository;
    private final PollOptionMapper pollOptionMapper;

    @Override
    public void createDiscussionWithPoll(DiscussionDTO data) {
        PollEntity pollEntity = PollEntity.builder()
            .title(data.getPollTitle())
            .pollOptionEntities(new HashSet<>())
            .build();

        pollEntity = pollService.savePoll(pollEntity);

        for (PollOptionDTO option : data.getPollOptions()) {
            PollOptionEntity pollOption = pollOptionMapper.mapFromPollOptionDTO(option);
            pollOption.setPoll(pollEntity);
            pollOptionRepository.save(pollOption);
            pollEntity.getPollOptionEntities().add(pollOption);
        }

        DiscussionEntity discussionEntity = DiscussionEntity.builder()
            .title(data.getDiscussionTitle())
            .text(data.getDiscussionText())
            .poll(pollEntity)
            .tags(new HashSet<>())
            .build();

        assert discussionEntity.getTags() != null;
        discussionEntity.getTags().addAll(data.getTags().stream()
            .map(tagService::findByTitle)
            .toList());
        discussionRepository.save(discussionEntity);
    }
}
