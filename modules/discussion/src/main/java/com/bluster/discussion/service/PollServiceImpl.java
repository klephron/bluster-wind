package com.bluster.discussion.service;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.PollService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class PollServiceImpl implements PollService {

    private final PollRepository pollRepository;

    @Override
    @Transactional
    public PollData savePoll(PollData pollData) {
        return pollRepository.save(pollData);
    }
}
