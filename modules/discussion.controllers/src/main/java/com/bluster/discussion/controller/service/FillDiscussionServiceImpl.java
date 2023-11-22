package com.bluster.discussion.controller.service;

import com.bluster.discussion.controller.mapper.*;
import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.controller.model.PollDTO;
import com.bluster.discussion.controller.model.PollVoteInfoDTO;
import com.bluster.discussion.exception.PollOptionNotFoundException;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollPageData;
import com.bluster.discussion.service.PollPageServiceImpl;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.discussion.service.api.DiscussionReactionService;
import com.bluster.discussion.service.api.PollOptionService;
import com.bluster.discussion.service.api.PollService;
import com.bluster.user.controller.service.UserAuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.stream.Collectors;


@Service
@RequiredArgsConstructor
public class FillDiscussionServiceImpl implements FillDiscussionService {

    private final DiscussionMapper discussionMapper;
    private final PollOptionMapper pollOptionMapper;
    private final PollPageMapper pollPageMapper;
    private final PollMapper pollMapper;
    private final CommentMapper commentMapper;
    private final PollOptionService pollOptionService;
    private final CommentService commentService;
    private final PollService pollService;
    private final DiscussionReactionService discussionReactionService;
    private final UserAuthService userAuthService;
    private final PollPageServiceImpl pollPageService;

    @Override
    public DiscussionDTO completeDiscussion(DiscussionData discussionData) {
        Long userId = userAuthService.getUserId();
        DiscussionDTO discussionDTO = discussionMapper.mapFromDiscussionData(discussionData);
        PollData poll = pollService.findByDiscussionId(discussionData.getId());


        PollDTO pollDTO = pollMapper.mapFromPollData(poll);
        PollVoteInfoDTO pollVoteInfoDTO = pollDTO.getVoteInfo();

        if (poll.getPollExpiration() != null) {
            pollVoteInfoDTO.setPollExpired(true);
            pollVoteInfoDTO.setVoteOptionId(pollOptionMapper.mapFromPollOptionData(
                pollOptionService.findByPollIdAndUserId(poll.getId(), userId)
                    .orElseThrow(PollOptionNotFoundException::new)));
            pollVoteInfoDTO.setDateExpired(poll.getExpirationDate());
        }
        pollDTO.setVoteInfo(pollVoteInfoDTO);

        discussionDTO.setPoll(pollDTO);

        for (PollPageData pollPageData : pollPageService.findByPoll(poll)) {
            discussionDTO.getPoll().getPollPages().add(pollPageMapper.mapFromPollPageData(pollPageData));
        }

        discussionDTO.setComments(commentService.findByDiscussion(discussionData).stream()
            .map(commentMapper::mapFromCommentData)
            .limit(3)
            .toList());
        discussionDTO.setCountLikes(discussionReactionService.findReactionsByDiscussionIdAndUpvote(discussionData.getId()).size());
        // TODO: setWatchCount

        return discussionDTO;
    }
}
