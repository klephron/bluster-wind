package com.bluster.poll.service;

import com.bluster.poll.exception.NoAccessToPollException;
import com.bluster.poll.exception.PollAlreadyExpiredException;
import com.bluster.poll.exception.PollNotFoundException;
import com.bluster.poll.exception.PollOptionNotFoundException;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollExpirationData;
import com.bluster.poll.model.PollOptionData;
import com.bluster.poll.model.enums.CauseType;
import com.bluster.poll.repository.PollExpirationRepository;
import com.bluster.poll.repository.PollOptionRepository;
import com.bluster.poll.repository.PollRepository;
import com.bluster.poll.service.api.PollAccessValidator;
import com.bluster.poll.service.api.PollService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;


@Service
@RequiredArgsConstructor
public class PollServiceImpl implements PollService {

    private final PollRepository pollRepository;
    private final PollExpirationRepository pollExpirationRepository;
    private final UserRepository userRepository;
    private final PollOptionRepository pollOptionRepository;
    private final PollAccessValidator pollAccessValidator;

    @Override
    @Transactional
    public PollData savePoll(PollData pollData) {
        return pollRepository.save(pollData);
    }


    @Override
    @Transactional
    public void vote(Long pollId, Long pollOptionId, Long userId) {
        PollData poll = pollRepository.findById(pollId)
            .orElseThrow(() -> new PollNotFoundException(pollId));
        PollOptionData pollOption = pollOptionRepository.findById(pollOptionId)
            .orElseThrow(() -> new PollOptionNotFoundException(pollOptionId));

        if (poll.getPollOption().contains(pollOption)) {
            UserData user = userRepository.findById(userId)
                .orElseThrow(() -> new UserNotFoundException(userId));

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

        if (!pollAccessValidator.checkAccessToPoll(pollId, userId)) {
            throw new NoAccessToPollException();
        }

        pollOptionRepository.deleteById(pollOptionId);

        return pollRepository.findById(pollId)
            .orElseThrow(() -> new PollNotFoundException(pollId));
    }
}
