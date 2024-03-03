package com.bluster.service;

import com.bluster.service.api.PollExpirationService;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollExpirationData;
import com.bluster.poll.model.enums.CauseType;
import com.bluster.poll.repository.PollExpirationRepository;
import com.bluster.poll.repository.PollRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.ZoneOffset;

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
