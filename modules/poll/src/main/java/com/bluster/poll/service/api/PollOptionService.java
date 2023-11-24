package com.bluster.poll.service.api;

import com.bluster.poll.model.PollOptionData;

import java.util.Optional;

public interface PollOptionService {
    Optional<PollOptionData> findByPollIdAndUserId(Long pollId, Long userId);
}
