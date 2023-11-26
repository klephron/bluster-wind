package com.bluster.discussion.service;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.dto.api.ReactionCounters;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.api.DiscussionReactionService;
import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.repository.DiscussionReactionRepository;
import com.bluster.discussion.service.api.ReactionService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DiscussionReactionServiceImpl implements DiscussionReactionService {

    private final DiscussionReactionRepository discussionReactionRepository;
    private final DiscussionRepository discussionRepository;
    private final UserRepository userRepository;
    private final ReactionService reactionService;

    @Override
    public List<ReactionData> getReactions(Long discussionId, ReactionEnum reaction) {
        if (reaction == ReactionEnum.UPVOTE) {
            return discussionReactionRepository.findReactionsByDiscussionIdAndUpvote(discussionId);
        }
        else {
            throw new IllegalArgumentException();
        }
    }

    // todo
    @Override
    @Transactional
    public ReactionCounters react(Long discussionId, Long userId, ReactionEnum reaction) {

        DiscussionData discussionData = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        UserData user = userRepository.findById(userId).orElseThrow(UserNotFoundException::new);

        ReactionData reactionData = ReactionData.builder()
            .discussion(discussionData)
            .user(user)
            .reaction(reaction)
            .build();

        return reactionService.reactDiscussion(reactionData);
    }
}
