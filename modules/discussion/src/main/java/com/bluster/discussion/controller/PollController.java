package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.PollApi;
import com.bluster.discussion.model.dto.PollDTO;
import com.bluster.discussion.service.api.PollService;
import com.bluster.security.UserDetailsImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@CrossOrigin
public class PollController implements PollApi {
    private final PollService pollService;

    @Override
    public ResponseEntity<Void> vote(Long pollId, Long pollOptionId) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();
        pollService.vote(pollId, pollOptionId, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public ResponseEntity<PollDTO> deleteOption(Long pollId, Long pollOptionId) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();
        return new ResponseEntity<>(pollService.deleteOption(pollId, pollOptionId, userId), HttpStatus.OK);
    }
}
