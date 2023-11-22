package com.bluster.discussion.service;

import com.bluster.discussion.exception.NoAccessException;
import com.bluster.discussion.exception.PollAlreadyExpiredException;
import com.bluster.discussion.exception.PollNotFoundException;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollExpirationData;
import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.model.enums.CauseType;
import com.bluster.discussion.repository.PollExpirationRepository;
import com.bluster.discussion.repository.PollOptionRepository;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.AccessValidatorService;
import com.bluster.discussion.service.api.PollService;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;
import java.util.List;


@Service
@RequiredArgsConstructor
public class PollServiceImpl implements PollService {

    private final PollRepository pollRepository;
    private final PollExpirationRepository pollExpirationRepository;
    private final UserRepository userRepository;
    private final PollOptionRepository pollOptionRepository;
    private final AccessValidatorService accessValidatorService;

    @Override
    @Transactional
    public PollData savePoll(PollData pollData) {
        return pollRepository.save(pollData);
    }


    @Override
    @Transactional
    public void vote(Long pollId, Long pollOptionId, Long userId) {
        PollData poll = pollRepository.findById(pollId)
            .orElseThrow(() -> new EntityNotFoundException("Poll not found"));
        PollOptionData pollOption = pollOptionRepository.findById(pollOptionId)
            .orElseThrow(() -> new EntityNotFoundException("Poll Option not found"));

        if (poll.getPollOption().contains(pollOption)) {
            UserData user = userRepository.findById(userId)
                .orElseThrow(() -> new EntityNotFoundException("User not found"));

            pollOption.setUser(user);
            pollOptionRepository.save(pollOption);
        }
    }

    @Override
    @Transactional
    public void finishPollManually(Long pollId) {
        PollData poll = pollRepository.findById(pollId)
            .orElseThrow(() -> new PollNotFoundException(pollId));
        if (poll.getPollExpiration() != null) {
            throw new PollAlreadyExpiredException(pollId);
        }
        PollExpirationData pollExpiration = PollExpirationData.builder()
            .cause(CauseType.MANUAL)
            .expiredDate(OffsetDateTime.now())
            .build();
        pollExpirationRepository.save(pollExpiration);
        poll.setPollExpiration(pollExpiration);
        pollRepository.save(poll);

    }

    @Override
    @Transactional
    public PollData deleteOption(Long pollId, Long pollOptionId, Long userId) {

        if (!accessValidatorService.checkAccessToPoll(pollId, userId)) {
            throw new NoAccessException();
        }

        pollOptionRepository.deleteById(pollOptionId);

        return pollRepository.findById(pollId)
            .orElseThrow(() -> new PollNotFoundException(pollId));
    }

    @Override
    @Transactional
    public PollData findByDiscussionId(Long discussionId) {
        return pollRepository.findByDiscussionId(discussionId);
    }
}
