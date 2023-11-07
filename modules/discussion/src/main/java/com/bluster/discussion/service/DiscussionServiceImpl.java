package com.bluster.discussion.service;

import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.mapper.DiscussionMapper;
import com.bluster.discussion.mapper.PollOptionMapper;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.dto.DiscussionCreateDto;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.model.dto.PollOptionDTO;
import com.bluster.discussion.model.dto.ReactionsDTO;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.repository.PollOptionRepository;
import com.bluster.discussion.service.api.*;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;

@Service
@RequiredArgsConstructor
public class DiscussionServiceImpl implements DiscussionService {

    private final DiscussionRepository discussionRepository;
    private final PollService pollService;
    private final TagService tagService;
    private final PollOptionRepository pollOptionRepository;
    private final PollOptionMapper pollOptionMapper;
    private final DiscussionMapper discussionMapper;
    private final UserRepository userRepository;
    private final ReactionService reactionService;
    private final ReactionCacheService reactionCacheService;

    @Override
    @Transactional
    public void createDiscussionWithPoll(Long userId, DiscussionCreateDto data) {

        PollData pollData = PollData.builder()
            .title(data.getPollTitle())
            .pollOption(new HashSet<>())
            .expirationDate(data.getExpirationPollDate())
            .build();

        pollData = pollService.savePoll(pollData);

        for (PollOptionDTO option : data.getPollOptions()) {
            PollOptionData pollOption = pollOptionMapper.mapFromPollOptionDTO(option);
            pollOption.setPoll(pollData);
            pollOptionRepository.save(pollOption);
            pollData.getPollOption().add(pollOption);
        }

        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);


        DiscussionData discussionData = DiscussionData.builder()
            .title(data.getDiscussionTitle())
            .text(data.getDiscussionText())
            .poll(pollData)
            .user(user)
            .tags(new HashSet<>())
            .build();

        assert discussionData.getTags() != null;
        discussionData.getTags().addAll(data.getTags().stream()
            .map(tagService::findByTitle)
            .toList());
        DiscussionData savedDiscussion = discussionRepository.save(discussionData);
        reactionCacheService.createCounters(ReactableEnum.DISCUSSION, savedDiscussion.getId());

    }

    @Override
    @Transactional
    public Page<DiscussionDTO> findByTag(String tagName, Pageable pageable) {
        Page<DiscussionData> discussionData = discussionRepository.findByTagsTitleOrderByCreatedDateDesc(tagName, pageable);
        return discussionData.map(discussionMapper::mapFromDiscussionData);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DiscussionDTO> getPageOfDiscussions(Pageable pageable) {
        Page<DiscussionData> discussionData = discussionRepository.findAllByOrderByCreatedDateDesc(pageable);
        return discussionData.map(discussionMapper::mapFromDiscussionData);
    }

    @Override
    @Transactional
    public ReactionsDTO react(Long discussionId, Long userId, ReactionEnum reaction) {

        DiscussionData discussionData = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);

        ReactionData reactionData = ReactionData.builder()
            .discussion(discussionData)
            .user(user)
            .reaction(reaction)
            .build();

        return reactionService.reactDiscussion(reactionData);
    }
}
