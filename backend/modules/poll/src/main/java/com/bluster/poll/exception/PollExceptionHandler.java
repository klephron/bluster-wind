package com.bluster.poll.exception;

import com.bluster.controller.model.ErrorResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class PollExceptionHandler {

    @ExceptionHandler(InvalidExpirationDateException.class)
    ResponseEntity<ErrorResponse> invalidExpirationDateHandler(InvalidExpirationDateException e) {
        return new ResponseEntity<>(new ErrorResponse("Expiration date should be after current date"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(PollAlreadyExpiredException.class)
    ResponseEntity<ErrorResponse> pollAlreadyExpiredDateHandler(PollAlreadyExpiredException e) {
        return new ResponseEntity<>(new ErrorResponse("This poll already expired"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(PollNotFoundException.class)
    ResponseEntity<ErrorResponse> pollNotFoundHandler(PollNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(PollOptionNotFoundException.class)
    ResponseEntity<ErrorResponse> pollOptionsNotFoundHandler(PollOptionNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(PollOptionsEmptyException.class)
    ResponseEntity<ErrorResponse> pollOptionsEmptyHandler(PollOptionsEmptyException e) {
        return new ResponseEntity<>(new ErrorResponse("Poll options cannot be empty"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(PollPageEmptyException.class)
    ResponseEntity<ErrorResponse> pollPageEmptyHandler(PollPageEmptyException e) {
        return new ResponseEntity<>(new ErrorResponse("Poll page cannot be empty"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(NoAccessToPollException.class)
    ResponseEntity<ErrorResponse> noAccessToPollHandler(NoAccessToPollException e) {
        return new ResponseEntity<>(new ErrorResponse("No access to this poll"), HttpStatus.FORBIDDEN);
    }

    @ExceptionHandler(PollCurrentlyActiveException.class)
    ResponseEntity<ErrorResponse> pollCurrentlyActiveException(PollCurrentlyActiveException e) {
        return new ResponseEntity<>(new ErrorResponse("The survey is currently active"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(SummaryNotFoundException.class)
    ResponseEntity<ErrorResponse> summaryNotFoundException(SummaryNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(SummaryAlreadyExistsException.class)
    ResponseEntity<ErrorResponse> summaryNotFoundException(SummaryAlreadyExistsException e) {
        return new ResponseEntity<>(new ErrorResponse("Summary already exists"), HttpStatus.BAD_REQUEST);
    }
}
