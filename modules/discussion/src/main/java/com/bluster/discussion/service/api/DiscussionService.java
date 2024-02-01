package com.bluster.discussion.service.api;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.DiscussionCreationInfo;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface DiscussionService {

    DiscussionData findById(Long id);

    void create(Long userId, DiscussionCreationInfo discussionCreationInfo);

    void delete(Long discussionId, Long userId);

    Page<DiscussionData> findByTitle(String title, Pageable pageable);
}
