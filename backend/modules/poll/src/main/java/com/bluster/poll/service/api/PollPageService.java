package com.bluster.poll.service.api;

import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollPageData;

import java.util.List;

public interface PollPageService {

    List<PollPageData> findByPoll(PollData pollData);
}
