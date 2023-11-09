package com.bluster.discussion.service.api;

public interface AccessValidatorService {

    boolean checkAccessToDiscussion(Long discussionId, Long userId);

    boolean checkAccessToPoll(Long pollId, Long userId);

}
