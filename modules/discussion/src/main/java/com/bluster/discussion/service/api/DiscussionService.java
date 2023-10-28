package com.bluster.discussion.service.api;

import com.bluster.discussion.model.dto.DiscussionCreateDto;
import com.bluster.discussion.model.dto.DiscussionDTO;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface DiscussionService {

    void createDiscussionWithPoll(DiscussionCreateDto data);

    Page<DiscussionDTO> findByTag(String tagName, Pageable pageable);

    Page<DiscussionDTO> getPageOfDiscussions(Pageable pageable);
}
