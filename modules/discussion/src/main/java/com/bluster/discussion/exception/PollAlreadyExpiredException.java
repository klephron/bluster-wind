package com.bluster.discussion.exception;

public class PollAlreadyExpiredException extends RuntimeException {

    public PollAlreadyExpiredException(Long pollId) {
        super("ID " + pollId + "poll expired");
    }
}
