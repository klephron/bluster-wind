package com.bluster.discussion.exception;

public class DiscussionNotFoundException extends RuntimeException {

    public DiscussionNotFoundException(Long discussionId) {
        super("Discussion with id " + discussionId + " not found!");
    }
}
