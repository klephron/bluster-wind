package com.bluster.discussion.service;

import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.exception.NoAccessException;
import com.bluster.discussion.exception.TagNotFoundException;
import com.bluster.discussion.mapper.DiscussionMapper;
import com.bluster.discussion.mapper.PollOptionMapper;
import com.bluster.discussion.mapper.TagMapper;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.dto.*;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.repository.PollOptionRepository;
import com.bluster.discussion.repository.TagRepository;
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
    private final TagRepository tagRepository;
    private final PollService pollService;
    private final TagService tagService;
    private final PollOptionRepository pollOptionRepository;
    private final PollOptionMapper pollOptionMapper;
    private final DiscussionMapper discussionMapper;
    private final TagMapper tagMapper;
    private final UserRepository userRepository;
    private final ReactionService reactionService;
    private final ReactionCacheService reactionCacheService;
    private final AccessValidatorService accessValidatorService;

    @Override
    @Transactional
    public void createDiscussionWithPoll(Long userId, DiscussionCreateDto data) {

        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);

        DiscussionData discussionData = DiscussionData.builder()
            .title(data.getDiscussionTitle())
            .text(data.getDiscussionText())
            .user(user)
            .tags(new HashSet<>())
            .build();

        discussionData.getTags().addAll(data.getTags().stream()
            .map(tag -> tagMapper.mapFromTagDTO(tagService.findByTitle(tag.getTitle())))
            .toList());
        DiscussionData savedDiscussion = discussionRepository.save(discussionData);

        PollData pollData = PollData.builder()
            .title(discussionData.getTitle())
            .discussion(savedDiscussion)
            .pollOption(new HashSet<>())
            .expirationDate(data.getExpirationPollDate())
            .design(data.getPollDesign())
            .build();

        pollData = pollService.savePoll(pollData);

        for (PollOptionDTO option : data.getPollOptions()) {
            PollOptionData pollOption = pollOptionMapper.mapFromPollOptionDTO(option);
            pollOption.setPoll(pollData);
            pollOptionRepository.save(pollOption);
            pollData.getPollOption().add(pollOption);
        }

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

    @Override
    @Transactional
    public void deleteDiscussion(Long discussionId, Long userId) {
        if (!discussionRepository.existsByIdAndUserId(discussionId, userId)) {
            throw new DiscussionNotFoundException(discussionId);
        }

        if (!accessValidatorService.checkAccessToDiscussion(discussionId, userId)) {
            throw new NoAccessException();
        }

        discussionRepository.deleteById(discussionId);
    }

    @Override
    @Transactional
    public void deleteTag(Long discussionId, TagDTO tag, Long userId) {
        DiscussionData discussion = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        if (!tagRepository.existsByTitle(tag.getTitle())) {
            throw new TagNotFoundException(tag.getTitle());
        }

        if (!accessValidatorService.checkAccessToDiscussion(discussionId, userId)) {
            throw new NoAccessException();
        }

        discussion.getTags().remove(
            tagRepository.findByTitle(tag.getTitle()).orElseThrow(
                () -> new TagNotFoundException(tag.getTitle())
            )
        );

        discussionRepository.save(discussion);
    }
}
