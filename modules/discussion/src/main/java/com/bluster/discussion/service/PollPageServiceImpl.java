package com.bluster.discussion.service;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollPageData;
import com.bluster.discussion.repository.PollPageRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class PollPageServiceImpl {

    private final PollPageRepository pollPageRepository;

    public List<PollPageData> findByPoll(PollData pollData) {
        return pollPageRepository.findByPollData(pollData);
    }
}
