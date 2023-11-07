package com.bluster.discussion.service.worker;

/**
 * <p>
 * The {@code PollExpirationObserver} interface defines a method for scheduled tasks that find polls with an expiration date between now and the next half-hour.
 * The polls are then added to the poll queue for processing.
 * This task is scheduled to run every half-hour, with a fixed rate of 1800000 milliseconds.
 * </p>
 *
 * @author gmotrich
 */
interface PollExpirationObserver {

    /**
     * Scheduled task that finds polls with an expiration date between now and the next half-hour.
     * It fills the poll queue with the found polls, allowing them to be processed.
     * This task is scheduled to run every half-hour, with a fixed rate of 1800000 milliseconds.
     */
    void findPolls();
}
