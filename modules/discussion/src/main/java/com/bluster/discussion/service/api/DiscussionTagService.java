package com.bluster.discussion.service.api;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.TagData;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface DiscussionTagService {

    void deleteTagFromDiscussion(Long discussionId, TagData tag, Long userId);
}
