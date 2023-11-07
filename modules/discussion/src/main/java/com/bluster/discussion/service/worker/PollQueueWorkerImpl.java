package com.bluster.discussion.service.worker;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.service.api.PollExpirationService;
import com.bluster.discussion.service.worker.api.PollQueueWorker;
import jakarta.annotation.PreDestroy;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.time.OffsetDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.PriorityQueue;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

@Component
@RequiredArgsConstructor
@Slf4j
public class PollQueueWorkerImpl implements PollQueueWorker {

    private final PollExpirationService pollExpirationService;
    private final PriorityQueue<PollData> pollQueue = new PriorityQueue<>(Comparator.comparing(PollData::getExpirationDate));
    private final ScheduledExecutorService executorService = Executors.newScheduledThreadPool(1);

    @Override
    public void accept(List<PollData> polls) {
        pollQueue.addAll(polls);
        cleanPollQueue();
    }

    private void cleanPollQueue() {
        while (!pollQueue.isEmpty()) {
            PollData nextPoll = pollQueue.poll();
            long delay = Duration.between(OffsetDateTime.now(), nextPoll.getExpirationDate()).toMillis();
            executorService.schedule(() -> {

                pollExpirationService.handlePollExpiration(nextPoll);

            }, delay, TimeUnit.MILLISECONDS);
        }
    }

    @PreDestroy
    public void destroy() {
        executorService.shutdownNow();
    }
}
