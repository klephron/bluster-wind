package com.bluster.tag.exception;

public class FavoriteTagNotFoundException extends RuntimeException {
    public FavoriteTagNotFoundException(String tagTitle) {
        super("Tag " + tagTitle + " not found!");
    }
}
