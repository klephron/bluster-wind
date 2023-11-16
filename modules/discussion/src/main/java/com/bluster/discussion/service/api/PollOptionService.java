package com.bluster.discussion.service.api;

import com.bluster.discussion.model.PollOptionData;

import java.util.Optional;

public interface PollOptionService {
    Optional<PollOptionData> findByPollIdAndUserId(Long pollId, Long userId);
}
