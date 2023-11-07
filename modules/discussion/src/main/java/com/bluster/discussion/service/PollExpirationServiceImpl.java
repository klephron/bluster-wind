package com.bluster.discussion.service;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollExpirationData;
import com.bluster.discussion.model.enums.CauseType;
import com.bluster.discussion.repository.PollExpirationRepository;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.PollExpirationService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class PollExpirationServiceImpl implements PollExpirationService {

    private final PollRepository pollRepository;

    private final PollExpirationRepository pollExpirationRepository;

    @Override
    @Transactional
    public void handlePollExpiration(PollData poll) {
        PollExpirationData pollExpiration = PollExpirationData.builder()
            .cause(CauseType.DUE_TO_EXPIRATION)
            .expiredDate(poll.getExpirationDate())
            .build();

        pollExpirationRepository.save(pollExpiration);
        poll.setPollExpiration(pollExpiration);
        pollRepository.save(poll);

    }
}
