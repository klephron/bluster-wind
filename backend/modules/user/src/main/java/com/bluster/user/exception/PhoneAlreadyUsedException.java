package com.bluster.user.exception;

public class PhoneAlreadyUsedException extends RuntimeException{
    public PhoneAlreadyUsedException(String message) {
        super(message);
    }
}
