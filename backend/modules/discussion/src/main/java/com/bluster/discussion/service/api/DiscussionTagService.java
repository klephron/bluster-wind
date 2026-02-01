package com.bluster.discussion.service.api;

import com.bluster.tag.model.TagData;

public interface DiscussionTagService {

    void deleteTagFromDiscussion(Long discussionId, TagData tag, Long userId);
}
