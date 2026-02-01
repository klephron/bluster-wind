package com.bluster.tag.exception;

import com.bluster.controller.model.ErrorResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class FavoriteTagExceptionHandler {

    @ExceptionHandler(FavoriteTagAlreadyExistsException.class)
    ResponseEntity<ErrorResponse> favoriteTagAlreadyExistsHandler(FavoriteTagAlreadyExistsException e) {
        return new ResponseEntity<>(new ErrorResponse("Favorite tag already exists"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(FavoriteTagNotFoundException.class)
    ResponseEntity<ErrorResponse> favoriteTagNotFoundHandler(FavoriteTagNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }
}
