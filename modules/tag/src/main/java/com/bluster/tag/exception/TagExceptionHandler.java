package com.bluster.tag.exception;

import com.bluster.controller.model.ErrorResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class TagExceptionHandler {

    @ExceptionHandler(TagAlreadyExistsException.class)
    ResponseEntity<ErrorResponse> tagAlreadyExistsHandler(TagAlreadyExistsException e) {
        return new ResponseEntity<>(new ErrorResponse("Tag already exists"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(TagNotFoundException.class)
    ResponseEntity<ErrorResponse> tagNotFoundHandler(TagNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }
}
