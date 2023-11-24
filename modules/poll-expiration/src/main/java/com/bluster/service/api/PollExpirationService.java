package com.bluster.service.api;

import com.bluster.poll.model.PollData;

public interface PollExpirationService {

    void handlePollExpiration(PollData poll);
}
