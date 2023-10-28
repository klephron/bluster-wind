package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.FeedApi;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.service.DiscussionServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@CrossOrigin
public class FeedController implements FeedApi {

    private final DiscussionServiceImpl discussionService;
    @Override
    public Page<DiscussionDTO> getFeed(int page, int countOnPage) {
        Pageable pageable = PageRequest.of(page, countOnPage);
        return discussionService.getPageOfDiscussions(pageable);
    }
}
