package com.bluster.discussion.service.api;

import com.bluster.discussion.model.PollData;

public interface PollService {

    PollData savePoll(PollData pollData);

    void vote(Long pollId, Long pollOptionId, Long userId);

    void finishPollManually(Long pollId);

    PollData deleteOption(Long pollId, Long pollOptionId, Long userId);
}
