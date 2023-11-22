package com.bluster.discussion.service.api;

import com.bluster.discussion.model.*;
import com.bluster.discussion.model.dto.PollInfo;
import com.bluster.discussion.model.enums.ReactionEnum;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.Map;

public interface DiscussionService {

    Page<DiscussionData> findByTag(String tagName, Pageable pageable);

    DiscussionData findById(Long id);

    Page<DiscussionData> getPageOfDiscussions(Pageable pageable);

    Map<String, Long> react(Long discussionId, Long userId, ReactionEnum reaction);

    void deleteDiscussion(Long discussionId, Long userId);

    void deleteTag(Long discussionId, TagData tag, Long userId);

    Page<DiscussionData> getSubscriptionFeed(Pageable pageable, Long id);

    Page<DiscussionData> getDiscussionByUser(Long userId, Pageable pageable);

    void createDiscussionWithPagePoll(Long userId, PollInfo pollInfo);
}
