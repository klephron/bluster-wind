package com.bluster.poll.service;

import com.bluster.poll.exception.PollCurrentlyActiveException;
import com.bluster.poll.exception.PollNotFoundException;
import com.bluster.poll.exception.SummaryAlreadyExistsException;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.SummaryData;
import com.bluster.poll.repository.PollRepository;
import com.bluster.poll.repository.SummaryRepository;
import com.bluster.poll.service.api.SummaryService;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
@RequiredArgsConstructor
public class SummaryServiceImpl implements SummaryService {

    private final SummaryRepository summaryRepository;
    private final PollRepository pollRepository;

    @Override
    public void addSummary(Long pollId, SummaryData summaryData) {
        PollData pollData = pollRepository.findById(pollId)
            .orElseThrow(() -> new PollNotFoundException(pollId));

        if (pollData.getPollExpiration() == null) {
            throw new PollCurrentlyActiveException();
        }

        summaryData.setPollData(pollData);

        try {
            summaryRepository.save(summaryData);
        } catch (DataIntegrityViolationException e) {
            throw new SummaryAlreadyExistsException();
        }
    }

    @Override
    public Optional<SummaryData> findByPoll(Long pollId) {
        PollData pollData = pollRepository.findById(pollId)
            .orElseThrow(() -> new PollNotFoundException(pollId));

        return summaryRepository.findByPollData(pollData);
    }
}
