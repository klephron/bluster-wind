package com.bluster.discussion.service;

import com.bluster.discussion.model.PollEntity;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.PollService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
@RequiredArgsConstructor
public class PollServiceImpl implements PollService {

    private final PollRepository pollRepository;

    @Override
    public PollEntity savePoll(PollEntity pollEntity) {
        return pollRepository.save(pollEntity);
    }
}
