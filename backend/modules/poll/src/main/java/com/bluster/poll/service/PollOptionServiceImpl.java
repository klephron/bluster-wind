package com.bluster.poll.service;

import com.bluster.poll.model.PollOptionData;
import com.bluster.poll.repository.PollOptionRepository;
import com.bluster.poll.service.api.PollOptionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class PollOptionServiceImpl implements PollOptionService {

    private final PollOptionRepository pollOptionRepository;
    @Override
    @Transactional
    public List<Optional<PollOptionData>> findByPollIdAndUserId(Long pollId, Long userId) {
        return pollOptionRepository.findByPollIdAndUserId(pollId, userId);
    }
}
