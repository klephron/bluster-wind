package com.bluster.user.exception;

public class AlreadyFollowingException extends RuntimeException{

    public AlreadyFollowingException(Long userId, Long followId) {
        super("User with id " + userId + "is already subscribed to user with id " + followId);
    }
}
