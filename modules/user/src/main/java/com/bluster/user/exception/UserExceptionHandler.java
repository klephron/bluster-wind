package com.bluster.user.exception;

import com.bluster.controller.model.ErrorResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class UserExceptionHandler {

    @ExceptionHandler(UserAlreadyExistsException.class)
    ResponseEntity<ErrorResponse> userAlreadyExistsHandler(UserAlreadyExistsException e) {
        return new ResponseEntity<>(new ErrorResponse("User already exists"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(UserNotFoundException.class)
    ResponseEntity<ErrorResponse> userNotFoundHandler(UserNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(AccountTypeNotFoundException.class)
    ResponseEntity<ErrorResponse> accountTypeNotFoundHandler(AccountTypeNotFoundException  e) {
        return new ResponseEntity<>(new ErrorResponse("Account type not found"), HttpStatus.INTERNAL_SERVER_ERROR);
    }
}
