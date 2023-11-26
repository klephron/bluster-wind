package com.bluster.discussion.service.api;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.PollInfo;

public interface DiscussionService {

    DiscussionData findById(Long id);

    void create(Long userId, PollInfo pollInfo);

    void delete(Long discussionId, Long userId);
}
