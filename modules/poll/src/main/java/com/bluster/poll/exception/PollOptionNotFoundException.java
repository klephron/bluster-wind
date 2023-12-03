package com.bluster.poll.exception;

public class PollOptionNotFoundException extends RuntimeException{

    public PollOptionNotFoundException(Long pollOptionId) {
        super("Poll option with id " + pollOptionId + " not found");
    }
}
