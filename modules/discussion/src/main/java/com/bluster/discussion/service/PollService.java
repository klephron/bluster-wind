package com.bluster.discussion.service;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.repository.PollRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class PollService {
  private final PollRepository pollRepository;

  public void savePoll(PollData pollData) {
    pollRepository.save(pollData);
  }
}
