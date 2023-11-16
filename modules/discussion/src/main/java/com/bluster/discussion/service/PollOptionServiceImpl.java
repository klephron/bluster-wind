package com.bluster.discussion.service;

import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.repository.PollOptionRepository;
import com.bluster.discussion.service.api.PollOptionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Service
@RequiredArgsConstructor
public class PollOptionServiceImpl implements PollOptionService {

    private final PollOptionRepository pollOptionRepository;
    @Override
    @Transactional
    public Optional<PollOptionData> findByPollIdAndUserId(Long pollId, Long userId) {
        return pollOptionRepository.findByPollIdAndUserId(pollId, userId);
    }
}
