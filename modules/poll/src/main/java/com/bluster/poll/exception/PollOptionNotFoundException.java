package com.bluster.poll.exception;

public class PollOptionNotFoundException extends RuntimeException{

    public PollOptionNotFoundException() {
        super("Poll option not found");
    }
}
