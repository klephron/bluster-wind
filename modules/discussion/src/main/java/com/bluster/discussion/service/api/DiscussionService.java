package com.bluster.discussion.service.api;

import com.bluster.discussion.model.dto.DiscussionCreateDto;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.model.dto.ReactionsDTO;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.model.enums.ReactionEnum;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface DiscussionService {

    void createDiscussionWithPoll(Long userId, DiscussionCreateDto data);

    Page<DiscussionDTO> findByTag(String tagName, Pageable pageable);

    Page<DiscussionDTO> getPageOfDiscussions(Pageable pageable);

    ReactionsDTO react(Long discussionId, Long userId, ReactionEnum reaction);

    void deleteDiscussion(Long discussionId, Long userId);

    void deleteTag(Long discussionId, TagDTO tag, Long userId);

}
