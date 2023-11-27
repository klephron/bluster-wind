package com.bluster.discussion.service;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.api.AccessValidatorService;
import com.bluster.poll.exception.NoAccessException;
import com.bluster.poll.exception.PollOptionsEmptyException;
import com.bluster.poll.exception.PollPageEmptyException;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollOptionData;
import com.bluster.poll.model.PollPageData;
import com.bluster.poll.repository.PollOptionRepository;
import com.bluster.poll.repository.PollPageRepository;
import com.bluster.poll.service.api.PollService;
import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.model.dto.PollInfo;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.discussion.service.api.ReactionCacheService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class DiscussionServiceImpl implements DiscussionService {

    private final DiscussionRepository discussionRepository;
    private final PollService pollService;
    private final PollOptionRepository pollOptionRepository;
    private final UserRepository userRepository;
    private final ReactionCacheService reactionCacheService;
    private final AccessValidatorService accessValidatorService;
    private final PollPageRepository pollPageRepository;

    @Override
    @Transactional
    public void create(Long userId, PollInfo pollInfo) {
        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);
        pollInfo.getDiscussionData().setUser(user);

        if (pollInfo.getPollPageData().isEmpty()) {
            throw new PollPageEmptyException();
        }

        Set<PollOptionData> pollOptionData = new HashSet<>();
        PollData pollData = pollService.savePoll(pollInfo.getPollData());
        pollInfo.getDiscussionData().setPoll(pollData);
        DiscussionData savedDiscussion = discussionRepository.save(pollInfo.getDiscussionData());
        for (PollPageData pollPageData : pollInfo.getPollPageData()) {
            if (pollPageData.getPollOptions().isEmpty()) {
                throw new PollOptionsEmptyException();
            }
            for (PollOptionData option : pollPageData.getPollOptions()) {
                option.setPoll(pollData);
                option.setPollPageData(pollPageData);
                pollOptionData.add(option);
                pollData.getPollOption().add(option);
            }
            pollPageData.setPollData(pollData);
            pollPageRepository.save(pollPageData);
        }

        pollOptionRepository.saveAll(pollOptionData);

        reactionCacheService.createCounters(ReactableEnum.DISCUSSION, savedDiscussion.getId());
    }

    @Override
    @Transactional
    public DiscussionData findById(Long id) {
        return discussionRepository.findById(id).orElseThrow(() -> new DiscussionNotFoundException(id));
    }

    @Override
    @Transactional
    public void delete(Long discussionId, Long userId) {
        if (!discussionRepository.existsByIdAndUserId(discussionId, userId)) {
            throw new DiscussionNotFoundException(discussionId);
        }

        if (!accessValidatorService.checkAccessToDiscussion(discussionId, userId)) {
            throw new NoAccessException();
        }

        discussionRepository.deleteById(discussionId);
    }
}
