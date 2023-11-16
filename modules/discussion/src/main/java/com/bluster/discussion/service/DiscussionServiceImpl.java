package com.bluster.discussion.service;

import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.exception.NoAccessException;
import com.bluster.discussion.exception.TagNotFoundException;
import com.bluster.discussion.model.*;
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

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class DiscussionServiceImpl implements DiscussionService {

    private final DiscussionRepository discussionRepository;
    private final TagRepository tagRepository;
    private final PollService pollService;
    private final PollOptionRepository pollOptionRepository;
    private final UserRepository userRepository;
    private final ReactionService reactionService;
    private final ReactionCacheService reactionCacheService;
    private final AccessValidatorService accessValidatorService;

    @Override
    @Transactional
    public void createDiscussionWithPoll(Long userId, DiscussionData discussion, PollData poll, List<PollOptionData> pollOptions) {

        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);
        discussion.setUser(user);

        DiscussionData savedDiscussion = discussionRepository.save(discussion);

        poll = pollService.savePoll(poll);

        for (PollOptionData option : pollOptions) {
            option.setPoll(poll);
            pollOptionRepository.save(option);
            poll.getPollOption().add(option);
        }

        reactionCacheService.createCounters(ReactableEnum.DISCUSSION, savedDiscussion.getId());
    }

    @Override
    @Transactional
    public Page<DiscussionData> findByTag(String tagName, Pageable pageable) {
        return discussionRepository.findByTagsTitleOrderByCreatedDateDesc(tagName, pageable);
    }

    @Override
    @Transactional
    public DiscussionData findById(Long id) {
        return discussionRepository.findById(id).orElseThrow(() -> new DiscussionNotFoundException(id));
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DiscussionData> getPageOfDiscussions(Pageable pageable) {
        return discussionRepository.findAllByOrderByCreatedDateDesc(pageable);
    }

    // todo
    @Override
    @Transactional
    public Map<String, Long> react(Long discussionId, Long userId, ReactionEnum reaction) {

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
    public void deleteTag(Long discussionId, TagData tag, Long userId) {
        DiscussionData discussion = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        if (!accessValidatorService.checkAccessToDiscussion(discussionId, userId)) {
            throw new NoAccessException();
        }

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

    @Override
    @Transactional
    public Page<DiscussionData> getSubscriptionFeed(Pageable pageable, Long id) {
        UserData user = userRepository.findById(id)
            .orElseThrow(() -> new UserNotFoundException(id));

        List<Long> followingIds = user.getFollowings().stream()
            .map(fol -> fol.getFollowing().getId())
            .collect(Collectors.toList());

        return discussionRepository.findByFollowingIds(followingIds, pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DiscussionData> getDiscussionByUser(Long userId, Pageable pageable) {
        if(!userRepository.existsById(userId)) {
            throw new UserNotFoundException(userId);
        }

        return discussionRepository.findAllByUserIdOrderByCreatedDateDesc(userId, pageable);
    }
}
