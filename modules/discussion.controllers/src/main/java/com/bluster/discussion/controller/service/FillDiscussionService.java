package com.bluster.discussion.controller.service;

import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.model.DiscussionData;

public interface FillDiscussionService {

    DiscussionDTO completeDiscussion(DiscussionData discussionData);
}
