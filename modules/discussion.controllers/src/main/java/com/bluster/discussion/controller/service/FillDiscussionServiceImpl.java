package com.bluster.discussion.controller.service;

import com.bluster.discussion.controller.mapper.CommentMapper;
import com.bluster.discussion.controller.mapper.DiscussionMapper;
import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.controller.model.DiscussionFeedDTO;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.CommentService;
import com.bluster.discussion.service.api.DiscussionReactionService;
import com.bluster.poll.controller.mapper.PollMapper;
import com.bluster.poll.controller.mapper.PollOptionMapper;
import com.bluster.poll.controller.mapper.PollPageMapper;
import com.bluster.poll.controller.mapper.SummaryMapper;
import com.bluster.poll.controller.model.PollDTO;
import com.bluster.poll.controller.model.PollVoteInfoDTO;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollPageData;
import com.bluster.poll.service.api.PollOptionService;
import com.bluster.poll.service.api.PollPageService;
import com.bluster.poll.service.api.SummaryService;
import com.bluster.user.controller.service.UserAuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Optional;

import java.time.ZoneId;

@Service
@RequiredArgsConstructor
public class FillDiscussionServiceImpl implements FillDiscussionService {

    private final DiscussionMapper discussionMapper;
    private final PollOptionMapper pollOptionMapper;
    private final PollPageMapper pollPageMapper;
    private final PollMapper pollMapper;
    private final CommentMapper commentMapper;
    private final SummaryMapper summaryMapper;
    private final PollOptionService pollOptionService;
    private final CommentService commentService;
    private final DiscussionReactionService discussionReactionService;
    private final UserAuthService userAuthService;
    private final PollPageService pollPageService;
    private final SummaryService summaryService;

    @Override
    public DiscussionDTO completeDiscussion(DiscussionData discussionData) {
        Long userId = userAuthService.getUserId();
        DiscussionDTO discussionDTO = discussionMapper.mapFromDiscussionData(discussionData);
        PollData poll = discussionData.getPoll();

        if(poll != null) {
            PollDTO pollDTO = pollMapper.mapFromPollData(poll);
            PollVoteInfoDTO pollVoteInfoDTO = new PollVoteInfoDTO();

            pollVoteInfoDTO.setPollExpired(poll.getPollExpiration() != null);

            pollVoteInfoDTO.setVoteOptionsIds(
                pollOptionService.findByPollIdAndUserId(poll.getId(), userId)
                    .stream()
                    .map(pollOptionData -> pollOptionMapper.mapFromPollOptionData(pollOptionData.orElse(null)))
                    .toList()
            );

            ZoneId systemZone = ZoneId.systemDefault();

            discussionDTO.setCreatedDate(discussionDTO.getCreatedDate().atZoneSameInstant(systemZone).toOffsetDateTime());
            pollDTO.setDateExpired(poll.getExpirationDate().atZoneSameInstant(systemZone).toOffsetDateTime());

            pollDTO.setVoteInfo(pollVoteInfoDTO);

            discussionDTO.setPoll(pollDTO);

            for (PollPageData pollPageData : pollPageService.findByPoll(poll)) {
                discussionDTO.getPoll().getPollPages().add(pollPageMapper.mapFromPollPageData(pollPageData));
            }

            summaryService.findByPoll(poll.getId()).ifPresent(summaryData -> pollDTO.setSummary(summaryMapper.mapFromSummaryData(summaryData)));
        }

        discussionDTO.setComments(commentService.findByDiscussionList(discussionData).stream()
            .map(commentMapper::mapFromCommentData)
            .limit(3)
            .toList());
        discussionDTO.setCountOfComments((long) commentService.findByDiscussionList(discussionData).size());
        discussionDTO.setCountLikes(discussionReactionService.getReactions(discussionData.getId(), ReactionEnum.UPVOTE).size());
        // TODO: setWatchCount

        return discussionDTO;
    }

    @Override
    public DiscussionFeedDTO completeDiscussionFeed(DiscussionData discussionData) {
        DiscussionFeedDTO discussionFeedDTO = discussionMapper.mapToDiscussionFeedDTO(discussionData);

        discussionFeedDTO.setPollInside(discussionData.getPoll() != null);

        discussionFeedDTO.setComments(commentService.findByDiscussionList(discussionData).stream()
            .map(commentMapper::mapFromCommentData)
            .limit(3)
            .toList());

        ZoneId systemZone = ZoneId.systemDefault();
        discussionFeedDTO.setCreatedDate(discussionFeedDTO.getCreatedDate().atZoneSameInstant(systemZone).toOffsetDateTime());

        discussionFeedDTO.setCountOfComments((long) commentService.findByDiscussionList(discussionData).size());
        discussionFeedDTO.setCountLikes(discussionReactionService.getReactions(discussionData.getId(), ReactionEnum.UPVOTE).size());

        return discussionFeedDTO;
    }
}
