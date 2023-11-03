package com.bluster.discussion.service;

import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.repository.PollOptionRepository;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.PollService;
import com.bluster.security.UserDetailsImpl;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Service
@RequiredArgsConstructor
public class PollServiceImpl implements PollService {

    private final PollRepository pollRepository;
    private final UserRepository userRepository;
    private final PollOptionRepository pollOptionRepository;

    @Override
    @Transactional
    public PollData savePoll(PollData pollData) {
        return pollRepository.save(pollData);
    }

    @Override
    @Transactional
    public void vote(Long pollId, Long pollOptionId, Long userId) {
        PollData poll = pollRepository.findById(pollId)
            .orElseThrow(() -> new EntityNotFoundException("Poll not found"));;
        PollOptionData pollOption = pollOptionRepository.findById(pollOptionId)
            .orElseThrow(() -> new EntityNotFoundException("Poll Option not found"));

        if (poll.getPollOption().contains(pollOption)) {
            UserData user = userRepository.findById(userId)
                .orElseThrow(() -> new EntityNotFoundException("User not found"));

            pollOption.setUser(user);
            pollOptionRepository.save(pollOption);
        }
    }
}
