package com.bluster.discussion.service.api;

import com.bluster.discussion.model.DiscussionData;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface FeedService {

    Page<DiscussionData> getPageOfDiscussions(Pageable pageable);

    Page<DiscussionData> getSubscriptionFeed(Pageable pageable, Long id);

    Page<DiscussionData> findByTag(String tagName, Pageable pageable);

    Page<DiscussionData> getDiscussionByUser(Long userId, Pageable pageable);
}
