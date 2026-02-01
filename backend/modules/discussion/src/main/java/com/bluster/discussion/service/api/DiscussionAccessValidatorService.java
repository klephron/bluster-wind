package com.bluster.discussion.service.api;

public interface DiscussionAccessValidatorService {

    boolean checkAccessToDiscussion(Long discussionId, Long userId);

}
