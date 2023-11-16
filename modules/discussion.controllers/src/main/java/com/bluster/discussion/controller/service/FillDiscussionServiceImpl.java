package com.bluster.discussion.controller.service;

import com.bluster.discussion.controller.mapper.CommentMapper;
import com.bluster.discussion.controller.mapper.DiscussionMapper;
import com.bluster.discussion.controller.mapper.PollOptionMapper;
import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.controller.model.PollVoteInfoDTO;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.discussion.service.api.DiscussionReactionService;
import com.bluster.discussion.service.api.PollOptionService;
import com.bluster.user.controller.service.UserAuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class FillDiscussionServiceImpl implements FillDiscussionService {

    private final DiscussionMapper discussionMapper;
    private final PollOptionMapper pollOptionMapper;
    private final CommentMapper commentMapper;
    private final PollOptionService pollOptionService;
    private final CommentService commentService;
    private final DiscussionReactionService discussionReactionService;
    private final UserAuthService userAuthService;

    @Override
    public DiscussionDTO completeDiscussion(DiscussionData discussionData) {

        Long userId = userAuthService.getUserId();

        DiscussionDTO discussionDTO = discussionMapper.mapFromDiscussionData(discussionData);
        PollVoteInfoDTO pollVoteInfoDTO = discussionDTO.getPoll().getVoteInfo();

        if (discussionData.getPoll().getPollExpiration() != null) {
            pollVoteInfoDTO.setPollExpired(true);
            pollVoteInfoDTO.setVoteOptionId(pollOptionMapper
                .mapFromPollOptionData(pollOptionService
                    .findByPollIdAndUserId(discussionData.getPoll().getId(), userId)
                    .orElseThrow()));
            pollVoteInfoDTO.setDateExpired(discussionData.getPoll().getExpirationDate());
        }

        discussionDTO.setComments(commentService.findByDiscussion(discussionData).stream()
            .map(commentMapper::mapFromCommentData)
            .toList());
        discussionDTO.setCountLikes(discussionReactionService.findReactionsByDiscussionIdAndUpvote(discussionData.getId()).size());

        // TODO: setWatchCount
        return discussionDTO;
    }
}
