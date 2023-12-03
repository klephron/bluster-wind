package com.bluster.poll.service.api;

public interface PollAccessValidator {

    boolean checkAccessToPoll(Long pollId, Long userId);
}
