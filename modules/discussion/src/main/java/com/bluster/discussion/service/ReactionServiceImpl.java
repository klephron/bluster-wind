package com.bluster.discussion.service;

import com.bluster.discussion.model.CommentReactionData;
import com.bluster.discussion.model.ReactionData;
import com.bluster.discussion.model.dto.ReactionCountersImpl;
import com.bluster.discussion.model.dto.api.ReactionCounters;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.repository.CommentReactionRepository;
import com.bluster.discussion.service.api.ReactionCacheService;
import com.bluster.discussion.service.api.ReactionService;
import com.bluster.discussion.exception.CommentReactionNotFoundException;
import com.bluster.discussion.exception.DiscussionReactionNotFoundException;
import com.bluster.discussion.model.enums.ReactableEnum;
import com.bluster.discussion.repository.DiscussionReactionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ReactionServiceImpl implements ReactionService {

    private final DiscussionReactionRepository discussionReactionRepository;
    private final CommentReactionRepository commentReactionRepository;
    private final ReactionCacheService reactionCacheService;

    @Override
    @Transactional
    public ReactionCounters reactDiscussion(ReactionData reactionData) {
        Long discussionId = reactionData.getDiscussion().getId();
        Long userId = reactionData.getUser().getId();
        ReactionEnum reaction = reactionData.getReaction();

        if (discussionReactionRepository.existsByDiscussionIdAndUserId(discussionId, userId)) {
            // если такая реакция уже стоит, то убираем её
            if (discussionReactionRepository.existsByDiscussionIdAndUserIdAndReaction(discussionId, userId, reaction)) {
                deleteDiscussionReaction(reactionData);
            } else {
                // если реакция другая, то убираем старую и ставим новую
                updateDiscussionReaction(reactionData);
            }
        } else {
            // если эта первая реакция пользователя
            addDiscussionReaction(reactionData);
        }

        // todo
        ReactionCounters reactionsCounters = new ReactionCountersImpl();
        for(ReactionEnum counter: ReactionEnum.values()) {
            reactionsCounters.put(counter,
                reactionCacheService.getCounter(ReactableEnum.DISCUSSION, discussionId, counter));
        }

        return reactionsCounters;

//        return ReactionsDTO.builder()
//            .upvotes(reactionCacheService.getCounter(ReactableEnum.DISCUSSION, discussionId, ReactionEnum.UPVOTE))
//            .downvotes(reactionCacheService.getCounter(ReactableEnum.DISCUSSION, discussionId, ReactionEnum.DOWNVOTE))
//            .build();

    }

    @Override
    @Transactional
    public ReactionCounters reactComment(CommentReactionData commentReactionData) {
        Long commentId = commentReactionData.getComment().getId();
        Long userId = commentReactionData.getUser().getId();
        ReactionEnum reaction = commentReactionData.getReaction();


        if (commentReactionRepository.existsByCommentIdAndUserId(commentId, userId)) {
            // если такая реакция уже стоит, то убираем её
            if (commentReactionRepository.existsByCommentIdAndUserIdAndReaction(commentId, userId, reaction)) {
                deleteCommentReaction(commentReactionData);
            } else {
                // если реакция другая, то убираем старую и ставим новую
                updateCommentReaction(commentReactionData);
            }
        } else {
            // если эта первая реакция пользователя
            addCommentReaction(commentReactionData);
        }

        ReactionCounters reactionsCounters = new ReactionCountersImpl();
        for(ReactionEnum counter: ReactionEnum.values()) {
            reactionsCounters.put(counter,
                reactionCacheService.getCounter(ReactableEnum.COMMENT, commentId, counter));
        }

        return reactionsCounters;

//        return ReactionsDTO.builder()
//            .upvotes(reactionCacheService.getCounter(ReactableEnum.COMMENT, commentId, ReactionEnum.UPVOTE))
//            .downvotes(reactionCacheService.getCounter(ReactableEnum.COMMENT, commentId, ReactionEnum.DOWNVOTE))
//            .build();
    }

    private void deleteDiscussionReaction(ReactionData reactionData) {
        discussionReactionRepository.delete(reactionData);

        reactionCacheService.decrementCounter(ReactableEnum.DISCUSSION,
            reactionData.getDiscussion().getId(),
            reactionData.getReaction());
    }

    private void updateDiscussionReaction(ReactionData reactionData) {
        Long discussionId = reactionData.getDiscussion().getId();
        Long userId = reactionData.getUser().getId();
        ReactionEnum reaction = reactionData.getReaction();

        ReactionData reactionDataFromDB = discussionReactionRepository.findByDiscussionIdAndUserId(discussionId, userId)
            .orElseThrow(DiscussionReactionNotFoundException::new);

        reactionCacheService.decrementCounter(ReactableEnum.DISCUSSION, discussionId, reactionDataFromDB.getReaction());
        discussionReactionRepository.save(reactionData);
        reactionCacheService.incrementCounter(ReactableEnum.DISCUSSION, discussionId, reaction);
    }

    private void addDiscussionReaction(ReactionData reactionData) {
        reactionCacheService.incrementCounter(ReactableEnum.DISCUSSION,
            reactionData.getDiscussion().getId(),
            reactionData.getReaction());

        discussionReactionRepository.save(reactionData);
    }

    private void deleteCommentReaction(CommentReactionData commentReactionData) {
        commentReactionRepository.delete(commentReactionData);

        reactionCacheService.decrementCounter(ReactableEnum.COMMENT,
            commentReactionData.getComment().getId(),
            commentReactionData.getReaction());
    }

    private void updateCommentReaction(CommentReactionData commentReactionData) {
        Long commentId = commentReactionData.getComment().getId();
        Long userId = commentReactionData.getUser().getId();
        ReactionEnum reaction = commentReactionData.getReaction();

        CommentReactionData commentReactionDataFromDB = commentReactionRepository.findByCommentIdAndUserId(commentId, userId)
            .orElseThrow(CommentReactionNotFoundException::new);

        reactionCacheService.decrementCounter(ReactableEnum.COMMENT, commentId,
            commentReactionDataFromDB.getReaction());

        commentReactionRepository.save(commentReactionData);
        reactionCacheService.incrementCounter(ReactableEnum.COMMENT, commentId, reaction);
    }

    private void addCommentReaction(CommentReactionData commentReactionData) {
        reactionCacheService.incrementCounter(ReactableEnum.COMMENT,
            commentReactionData.getComment().getId(),
            commentReactionData.getReaction());

        commentReactionRepository.save(commentReactionData);
    }

}
