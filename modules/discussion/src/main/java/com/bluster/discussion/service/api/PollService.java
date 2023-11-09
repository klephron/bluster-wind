package com.bluster.discussion.service.api;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.dto.PollDTO;

public interface PollService {

    PollData savePoll(PollData pollData);

    void vote(Long pollId, Long pollOptionId, Long userId);

    void finishPollManually(Long pollId);

    PollDTO deleteOption(Long pollId, Long pollOptionId, Long userId);
}
