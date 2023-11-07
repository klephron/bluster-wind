package com.bluster.discussion.service;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollExpirationData;
import com.bluster.discussion.model.enums.CauseType;
import com.bluster.discussion.repository.PollExpirationRepository;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.PollService;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;



@Service
@RequiredArgsConstructor
public class PollServiceImpl implements PollService {

    private final PollRepository pollRepository;

    private final PollExpirationRepository pollExpirationRepository;


    @Override
    @Transactional
    public PollData savePoll(PollData pollData) {
        return pollRepository.save(pollData);
    }

    @Override
    @Transactional
    public void finishPollManually(Long pollId) {
        PollData poll = pollRepository.findById(pollId).orElseThrow(EntityNotFoundException::new);
        if (poll.getPollExpiration() != null) {
            //throw new PollAlreadyExpiredException(pollId);
        }
        PollExpirationData pollExpiration = PollExpirationData.builder()
            .cause(CauseType.MANUAL)
            .expiredDate(OffsetDateTime.now())
            .build();
        pollExpirationRepository.save(pollExpiration);
        poll.setPollExpiration(pollExpiration);
        pollRepository.save(poll);

    }
}
