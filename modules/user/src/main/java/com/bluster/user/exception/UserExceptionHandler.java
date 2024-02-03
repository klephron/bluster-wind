package com.bluster.user.exception;

import com.bluster.controller.model.ErrorResponse;
import jakarta.validation.ValidationException;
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
    ResponseEntity<ErrorResponse> accountTypeNotFoundHandler(AccountTypeNotFoundException e) {
        return new ResponseEntity<>(new ErrorResponse("Account type not found"), HttpStatus.INTERNAL_SERVER_ERROR);
    }

    @ExceptionHandler(UsernameNotValidException.class)
    ResponseEntity<ErrorResponse> usernameNotValidHandler(UsernameNotValidException e) {
        return new ResponseEntity<>(new ErrorResponse("Username not valid"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(PasswordNotValidException.class)
    ResponseEntity<ErrorResponse> passwordNotValidHandler(PasswordNotValidException e) {
        return new ResponseEntity<>(new ErrorResponse("Password not valid"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(PhoneNotValidException.class)
    ResponseEntity<ErrorResponse> phoneNotValidHandler(PhoneNotValidException e) {
        return new ResponseEntity<>(new ErrorResponse("Phone not valid"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(AlreadyFollowingException.class)
    ResponseEntity<ErrorResponse> alreadyFollowingHandler(AlreadyFollowingException e) {
        return new ResponseEntity<>(new ErrorResponse("User already following"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(IdenticalIdException.class)
    ResponseEntity<ErrorResponse> identicalIdHandler(IdenticalIdException e) {
        return new ResponseEntity<>(new ErrorResponse("Unable to follow/unfollow to yourself"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(NotFollowingException.class)
    ResponseEntity<ErrorResponse> notFollowingHandler(NotFollowingException e) {
        return new ResponseEntity<>(new ErrorResponse("User isn't your follower"), HttpStatus.BAD_REQUEST);
    }


    @ExceptionHandler(UserNotAuthenticatedException.class)
    ResponseEntity<ErrorResponse> userNotAuthenticatedException(UserNotAuthenticatedException e) {
        return new ResponseEntity<>(new ErrorResponse("the user is not authenticated"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(FirstnameNotValidException.class)
    ResponseEntity<ErrorResponse> firstnameNotValidHandler(FirstnameNotValidException e) {
        return new ResponseEntity<>(new ErrorResponse("Firstname not valid. Should contain only" +
            " uppercase and lowercase letters."), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(LastnameNotValidException.class)
    ResponseEntity<ErrorResponse> lastnameNotValidHandler(LastnameNotValidException e) {
        return new ResponseEntity<>(new ErrorResponse("Lastname not valid. Should contain only" +
            " uppercase and lowercase letters."), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(PhoneAlreadyUsedException.class)
    ResponseEntity<ErrorResponse> phoneAlreadyUsedHandler(PhoneAlreadyUsedException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(UserBannedException.class)
    ResponseEntity<ErrorResponse> userBannedHandler(UserBannedException e) {
        return new ResponseEntity<>(new ErrorResponse("User has been banned"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(UserDeletedException.class)
    ResponseEntity<ErrorResponse> userDeletedHandler(UserDeletedException e) {
        return new ResponseEntity<>(new ErrorResponse("User has been deleted"), HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(ValidationException.class)
    ResponseEntity<ErrorResponse> nullPointerHandler(ValidationException e) {
        return new ResponseEntity<>(new ErrorResponse(e.getMessage()), HttpStatus.BAD_REQUEST);
    }

}
