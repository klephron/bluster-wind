package com.bluster.user.exception;

public class NotFollowingException extends RuntimeException{
    public NotFollowingException(Long userId, Long followId) {
        super("User with id " + userId + " not following not subscribed to user with id " + followId);
    }
}
