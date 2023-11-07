package com.bluster.discussion.service.api;

import com.bluster.discussion.model.PollData;

public interface PollService {

    PollData savePoll(PollData pollData);

    void finishPollManually(Long pollId);
}
