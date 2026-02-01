package com.bluster.poll.service.api;

import com.bluster.poll.model.PollOptionData;

import java.util.List;
import java.util.Optional;

public interface PollOptionService {
    List<Optional<PollOptionData>> findByPollIdAndUserId(Long pollId, Long userId);
}
