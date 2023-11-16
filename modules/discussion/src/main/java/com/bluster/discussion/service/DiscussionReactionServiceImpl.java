package com.bluster.discussion.service;

import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.repository.DiscussionReactionRepository;
import com.bluster.discussion.service.api.DiscussionReactionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DiscussionReactionServiceImpl implements DiscussionReactionService {

    private final DiscussionReactionRepository discussionReactionRepository;
    @Override
    public List<ReactionData> findReactionsByDiscussionIdAndUpvote(Long discussionId) {
        return discussionReactionRepository.findReactionsByDiscussionIdAndUpvote(discussionId);
    }
}
