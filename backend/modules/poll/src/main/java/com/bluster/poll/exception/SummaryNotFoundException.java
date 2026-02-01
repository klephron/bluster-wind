package com.bluster.poll.exception;

public class SummaryNotFoundException extends RuntimeException {
    public SummaryNotFoundException() {
        super("Summary not found");
    }
}
