package com.bluster.discussion.service;

import com.bluster.discussion.exception.AccountTypeNotFoundException;
import com.bluster.discussion.exception.PollNotFoundException;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.repository.PollRepository;
import com.bluster.discussion.service.api.AccessValidatorService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.AccountType;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.AccountTypeRepository;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class AccessValidatorServiceImpl implements AccessValidatorService {

    private final DiscussionRepository discussionRepository;
    private final UserRepository userRepository;
    private final AccountTypeRepository accountTypeRepository;
    private final PollRepository pollRepository;

    @Override
    @Transactional(readOnly = true)
    public boolean checkAccessToDiscussion(Long discussionId, Long userId) {
        if(discussionRepository.existsByIdAndUserId(discussionId, userId)) {
            return true;
        }
        else {
            UserData user = userRepository.findById(userId).orElseThrow(()->new UserNotFoundException(userId));
            AccountType accountType = accountTypeRepository.findById(user.getAccountTypeId().getId())
                .orElseThrow(AccountTypeNotFoundException::new).getName();

            return accountType.equals(AccountType.ADMIN);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public boolean checkAccessToPoll(Long pollId, Long userId) {
        PollData poll = pollRepository.findById(pollId)
            .orElseThrow(() -> new PollNotFoundException(pollId));
        Long discussionId = poll.getDiscussion().getId();
        return checkAccessToDiscussion(discussionId, userId);
    }


}
