package com.bluster.discussion.service.worker;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.worker.api.PollQueueWorker;
import lombok.RequiredArgsConstructor;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.concurrent.TimeUnit;

@Component
@RequiredArgsConstructor
class PollExpirationObserverImpl implements PollExpirationObserver {

    private static final int POLL_LOOKUP_DELAY_MINUTES = 30;

    private final PollRepository pollRepository;
    private final PollQueueWorker pollQueueWorker;

    @Override
    @Scheduled(fixedRate = POLL_LOOKUP_DELAY_MINUTES, timeUnit = TimeUnit.MINUTES)
    public void findPolls() {
        OffsetDateTime now = OffsetDateTime.now();
        OffsetDateTime futureDate = now.plusMinutes(POLL_LOOKUP_DELAY_MINUTES);
        List<PollData> polls = pollRepository.findByExpirationDateBetween(now, futureDate);
        pollQueueWorker.accept(polls);
    }
}
