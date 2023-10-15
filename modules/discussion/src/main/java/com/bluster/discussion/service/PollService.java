package com.bluster.discussion.service;

import com.bluster.discussion.model.PollEntity;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.PollServiceApi;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class PollService implements PollServiceApi {
  private final PollRepository pollRepository;

  @Override
  public void savePoll(PollEntity pollEntity) {
    pollRepository.save(pollEntity);
  }
}
