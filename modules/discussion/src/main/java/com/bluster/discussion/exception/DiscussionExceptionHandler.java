package com.bluster.discussion.exception;

import com.bluster.controller.model.ErrorResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class DiscussionExceptionHandler {

    @ExceptionHandler(DiscussionNotFoundException.class)
    ResponseEntity<ErrorResponse> discussionNotFoundHandler(DiscussionNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(CommentNotFoundException.class)
    ResponseEntity<ErrorResponse> commentNotFoundHandler(CommentNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(CommentReactionNotFoundException.class)
    ResponseEntity<ErrorResponse> commentReactionNotFoundHandler(CommentReactionNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse("Comment reaction not found"), HttpStatus.INTERNAL_SERVER_ERROR);
    }

    @ExceptionHandler(DiscussionReactionNotFoundException.class)
    ResponseEntity<ErrorResponse> discussionReactionNotFoundHandler(DiscussionReactionNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse("Discussion reaction not found"), HttpStatus.INTERNAL_SERVER_ERROR);
    }

    @ExceptionHandler(AccountTypeNotFoundException.class)
    ResponseEntity<ErrorResponse> accountTypeNotFoundHandler(AccountTypeNotFoundException  e) {
        return new ResponseEntity<>(new ErrorResponse("Account type not found"), HttpStatus.INTERNAL_SERVER_ERROR);
    }

    @ExceptionHandler(NoAccessException.class)
    ResponseEntity<ErrorResponse> noAccessExceptionHandler(NoAccessException e) {
        return new ResponseEntity<>(new ErrorResponse("No access to this entity"), HttpStatus.FORBIDDEN);
    }

    @ExceptionHandler(TagNotFoundException.class)
    ResponseEntity<ErrorResponse> tagNotFoundHandler(TagNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }
}
