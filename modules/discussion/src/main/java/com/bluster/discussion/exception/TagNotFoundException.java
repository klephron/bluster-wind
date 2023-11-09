package com.bluster.discussion.exception;

public class TagNotFoundException extends RuntimeException {
    public TagNotFoundException(String tagTitle) {
        super("Tag " + tagTitle + " not found!");
    }
}
