package com.bluster.poll.service;

import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollPageData;
import com.bluster.poll.repository.PollPageRepository;
import com.bluster.poll.service.api.PollPageService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class PollPageServiceImpl implements PollPageService {

    private final PollPageRepository pollPageRepository;

    @Override
    @Transactional
    public List<PollPageData> findByPoll(PollData pollData) {
        return pollPageRepository.findByPollData(pollData);
    }
}
