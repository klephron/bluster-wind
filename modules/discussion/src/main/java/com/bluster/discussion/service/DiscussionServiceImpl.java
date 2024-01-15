package com.bluster.discussion.service;

import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.exception.NoAccessToDiscussionException;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.DiscussionCreationInfo;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.api.DiscussionAccessValidatorService;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.discussion.service.api.ReactionCacheService;
import com.bluster.poll.exception.InvalidExpirationDateException;
import com.bluster.poll.exception.PollOptionsEmptyException;
import com.bluster.poll.exception.PollPageEmptyException;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollOptionData;
import com.bluster.poll.model.PollPageData;
import com.bluster.poll.repository.PollOptionRepository;
import com.bluster.poll.repository.PollPageRepository;
import com.bluster.poll.service.api.PollService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;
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
    private final DiscussionAccessValidatorService accessValidatorService;
    private final PollPageRepository pollPageRepository;

    @Override
    @Transactional
    public void create(Long userId, DiscussionCreationInfo discussionCreationInfo) {
        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);
        discussionCreationInfo.getDiscussionData().setUser(user);

        if(discussionCreationInfo.getPollData() != null && discussionCreationInfo.getPollPageData() != null) {
            discussionCreationInfo.getPollData().setUser(user);

            if (discussionCreationInfo.getPollPageData().isEmpty()) {
                throw new PollPageEmptyException();
            }
            if (discussionCreationInfo.getPollData().getExpirationDate().isBefore(OffsetDateTime.now())) {
                throw new InvalidExpirationDateException();
            }

            Set<PollOptionData> pollOptionData = new HashSet<>();
            PollData pollData = pollService.savePoll(discussionCreationInfo.getPollData());
            discussionCreationInfo.getDiscussionData().setPoll(pollData);
            for (PollPageData pollPageData : discussionCreationInfo.getPollPageData()) {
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
        }

        DiscussionData savedDiscussion = discussionRepository.save(discussionCreationInfo.getDiscussionData());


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
            throw new NoAccessToDiscussionException();
        }

        discussionRepository.deleteById(discussionId);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DiscussionData> findByTitle(String title, Pageable pageable) {
        return discussionRepository.searchAllByTitle(title, pageable);
    }
}
