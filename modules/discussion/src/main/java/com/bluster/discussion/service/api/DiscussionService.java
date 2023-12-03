package com.bluster.discussion.service.api;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.DiscussionCreationInfo;

public interface DiscussionService {

    DiscussionData findById(Long id);

    void create(Long userId, DiscussionCreationInfo discussionCreationInfo);

    void delete(Long discussionId, Long userId);
}
