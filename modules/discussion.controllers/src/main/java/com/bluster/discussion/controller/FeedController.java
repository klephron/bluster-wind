package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.FeedApi;
import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.controller.service.FillDiscussionService;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.service.DiscussionServiceImpl;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.discussion.service.api.FeedService;
import com.bluster.user.controller.service.UserAuthService;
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

    private final FeedService feedService;
    private final FillDiscussionService fillDiscussionService;
    private final UserAuthService userAuthService;

    @Override
    public Page<DiscussionDTO> getFeed(int page, int countOnPage) {
        Pageable pageable = PageRequest.of(page, countOnPage);
        Page<DiscussionData> pageOfDiscussions = feedService.getPageOfDiscussions(pageable);
        return pageOfDiscussions.map(fillDiscussionService::completeDiscussion);
    }

    @Override
    public Page<DiscussionDTO> getSubscriptionFeed(int page, int countOnPage) {
        Long id = userAuthService.getUserId();

        Pageable pageable = PageRequest.of(page, countOnPage);
        return feedService.getSubscriptionFeed(pageable, id).map(fillDiscussionService::completeDiscussion);
    }
}
