package com.bluster.discussion.exception;

public class PollNotFoundException extends RuntimeException {
    public PollNotFoundException(Long pollId) {
        super("Poll with id " + pollId + " not found!");
    }
}
