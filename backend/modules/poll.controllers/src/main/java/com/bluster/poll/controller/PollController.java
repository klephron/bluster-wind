package com.bluster.poll.controller;

import com.bluster.poll.controller.api.PollApi;
import com.bluster.poll.controller.mapper.PollMapper;
import com.bluster.poll.controller.mapper.SummaryMapper;
import com.bluster.poll.controller.model.PollDTO;
import com.bluster.poll.controller.model.SummaryDTO;
import com.bluster.poll.exception.SummaryAlreadyExistsException;
import com.bluster.poll.exception.SummaryNotFoundException;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.SummaryData;
import com.bluster.poll.service.api.PollService;
import com.bluster.poll.service.api.SummaryService;
import com.bluster.user.controller.service.UserAuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@CrossOrigin
public class PollController implements PollApi {

    private final PollService pollService;
    private final UserAuthService userAuthService;
    private final SummaryService summaryService;
    private final PollMapper pollMapper;
    private final SummaryMapper summaryMapper;

    @Override
    public ResponseEntity<Void> vote(Long pollId, Long pollOptionId) {
        Long userId = userAuthService.getUserId();
        pollService.vote(pollId, pollOptionId, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public ResponseEntity<PollDTO> deleteOption(Long pollId, Long pollOptionId) {
        Long userId = userAuthService.getUserId();

        PollData poll = pollService.deleteOption(pollId, pollOptionId, userId);
        PollDTO pollDto = pollMapper.mapFromPollData(poll);

        return new ResponseEntity<>(pollDto, HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> addSummary(Long pollId, SummaryDTO summaryDTO) {
        SummaryData summaryData = SummaryData.builder()
            .text(summaryDTO.getText())
            .build();

        summaryService.addSummary(pollId, summaryData);
        return new ResponseEntity<>(HttpStatus.CREATED);
    }

    @Override
    public ResponseEntity<SummaryDTO> getSummaryByPoll(Long pollId) {
        return ResponseEntity.ok(summaryMapper.mapFromSummaryData(summaryService.findByPoll(pollId)
            .orElseThrow(SummaryNotFoundException::new)));
    }
}
