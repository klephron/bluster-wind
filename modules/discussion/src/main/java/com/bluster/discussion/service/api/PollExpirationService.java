package com.bluster.discussion.service.api;

import com.bluster.discussion.model.PollData;

public interface PollExpirationService {

    void handlePollExpiration(PollData poll);
}
