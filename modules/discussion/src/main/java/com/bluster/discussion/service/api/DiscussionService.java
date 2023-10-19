package com.bluster.discussion.service.api;

import com.bluster.discussion.model.dto.DiscussionDTO;

public interface DiscussionService {

    void createDiscussionWithPoll(DiscussionDTO data);
}
