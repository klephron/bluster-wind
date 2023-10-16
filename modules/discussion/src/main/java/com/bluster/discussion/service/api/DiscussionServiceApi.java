package com.bluster.discussion.service.api;

import com.bluster.discussion.model.DiscussionEntity;
import com.bluster.discussion.model.DiscussionData;

public interface DiscussionServiceApi {

  DiscussionEntity createDiscussionWithPoll(DiscussionData data);
}
