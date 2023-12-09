package com.bluster.poll.service.api;

import com.bluster.poll.model.SummaryData;

import java.util.Optional;

public interface SummaryService {

    void addSummary(Long pollId, SummaryData summaryData);

    Optional<SummaryData> findByPoll(Long pollId);
}
