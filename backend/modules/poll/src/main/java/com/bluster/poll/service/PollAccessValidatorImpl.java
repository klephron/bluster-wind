package com.bluster.poll.service;

import com.bluster.poll.repository.PollRepository;
import com.bluster.poll.service.api.PollAccessValidator;
import com.bluster.user.exception.AccountTypeNotFoundException;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.AccountType;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.AccountTypeRepository;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@RequiredArgsConstructor
@Service
public class PollAccessValidatorImpl implements PollAccessValidator {

    private final UserRepository userRepository;
    private final AccountTypeRepository accountTypeRepository;
    private final PollRepository pollRepository;

    @Override
    @Transactional(readOnly = true)
    public boolean checkAccessToPoll(Long pollId, Long userId) {
        if(pollRepository.existsByIdAndUserId(pollId, userId)) {
            return true;
        }
        else {
            UserData user = userRepository.findById(userId).orElseThrow(() -> new UserNotFoundException(userId));
            AccountType accountType = accountTypeRepository.findById(user.getAccountTypeId().getId())
                .orElseThrow(AccountTypeNotFoundException::new).getName();

            return accountType.equals(AccountType.ADMIN);
        }
    }
}
