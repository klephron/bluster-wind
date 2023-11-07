package com.bluster.discussion.service.worker.api;

import com.bluster.discussion.model.PollData;

import java.util.List;

/**
 * <p>
 *     The {@code PollQueueWorker} interface is responsible for populating the poll queue with expired polls
 *     and handles them by scheduling tasks using ScheduledExecutorService to expire.
 * </p>
 *
 * @author gmotrich
 */
public interface PollQueueWorker {

    /**
     * <p>
     *     Fills the poll queue with the provided polls and starts the process of handling poll expiration.
     * </p>
     *
     * @param polls the polls to add to the queue
     */
    void accept(List<PollData> polls);
}
