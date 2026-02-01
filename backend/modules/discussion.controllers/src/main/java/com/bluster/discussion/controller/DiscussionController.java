package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.DiscussionApi;
import com.bluster.discussion.controller.mapper.DiscussionMapper;
import com.bluster.discussion.controller.mapper.ReactionsMapper;
import com.bluster.discussion.controller.model.*;
import com.bluster.discussion.controller.service.FillDiscussionService;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.dto.DiscussionCreationInfo;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.DiscussionReactionService;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.discussion.service.api.DiscussionTagService;
import com.bluster.discussion.service.api.FeedService;
import com.bluster.poll.controller.mapper.PollOptionMapper;
import com.bluster.poll.controller.mapper.PollPageMapper;
import com.bluster.poll.controller.model.PollPageDTO;
import com.bluster.poll.model.PollData;
import com.bluster.poll.model.PollOptionData;
import com.bluster.tag.controller.mapper.TagMapper;
import com.bluster.tag.controller.model.TagDTO;
import com.bluster.tag.model.TagData;
import com.bluster.tag.service.api.TagService;
import com.bluster.user.controller.service.UserAuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class DiscussionController implements DiscussionApi {

    private final DiscussionService discussionService;
    private final FillDiscussionService fillDiscussionService;
    private final DiscussionReactionService discussionReactionService;
    private final UserAuthService userAuthService;
    private final TagService tagService;
    private final DiscussionTagService discussionTagService;
    private final FeedService feedService;
    private final PollOptionMapper pollOptionMapper;
    private final TagMapper tagMapper;
    private final ReactionsMapper reactionsMapper;
    private final DiscussionMapper discussionMapper;
    private final PollPageMapper pollPageMapper;

    @Override
    public ResponseEntity<Void> createDiscussion(DiscussionCreateDTO request) {
        Long userId = userAuthService.getUserId();

        DiscussionData discussion = DiscussionData.builder()
            .title(request.getDiscussionTitle())
            .text(request.getDiscussionText())
            .design(request.getDiscussionDesign())
            .tags(new HashSet<>())
            .build();

        if (discussion.getTags() == null) {
            return new ResponseEntity<>(HttpStatus.BAD_REQUEST);
        }

        if (!request.getTags().isEmpty()) {
            discussion.getTags().addAll(
                request.getTags().stream()
                .map(tagDTO -> tagService.findByTitle(tagDTO.getTitle()))
                .toList()
            );
        }

        DiscussionCreationInfo discussionCreationInfo = DiscussionCreationInfo.builder()
            .discussion(discussion)
            .build();

        discussionService.create(userId, discussionCreationInfo);
        return new ResponseEntity<>(HttpStatus.CREATED);
    }

    @Override
    public ResponseEntity<Void> createDiscussionWithPoll(@RequestBody DiscussionCreateDTO request) {
        Long userId = userAuthService.getUserId();

        DiscussionData discussion = DiscussionData.builder()
            .title(request.getDiscussionTitle())
            .text(request.getDiscussionText())
            .design(request.getDiscussionDesign())
            .tags(new HashSet<>())
            .build();

        if (discussion.getTags() == null) {
            return new ResponseEntity<>(HttpStatus.BAD_REQUEST);
        }

        if (!request.getTags().isEmpty()) {
            discussion.getTags().addAll(
                request.getTags().stream()
                    .map(tagDTO -> tagService.findByTitle(tagDTO.getTitle()))
                    .toList()
            );
        }

        PollData poll = PollData.builder()
            .title(discussion.getTitle())
            .pollOption(new HashSet<>())
            .expirationDate(request.getExpirationPollDate())
            .build();

        Set<PollOptionData> pollOptions = request.getPollOptions().stream()
            .map(pollOptionMapper::mapFromPollOptionDTO).collect(Collectors.toSet());

        DiscussionCreationInfo discussionCreationInfo = DiscussionCreationInfo.builder()
            .discussion(discussion)
            .poll(poll)
            .page(pollPageMapper.mapFromPollPageDTO(new PollPageDTO(
                pollOptions.stream()
                    .map(pollOptionMapper::mapFromPollOptionData)
                    .collect(Collectors.toSet()))))
            .build();

        discussionService.create(userId, discussionCreationInfo);
        return new ResponseEntity<>(HttpStatus.CREATED);
    }

    @Override
    public ResponseEntity<Void> createDiscussionWithPagePoll(DiscussionCreateWithPollsDTO request) {
        Long userId = userAuthService.getUserId();

        DiscussionData discussion = DiscussionData.builder()
            .title(request.getDiscussionTitle())
            .text(request.getDiscussionText())
            .design(request.getDiscussionDesign())
            .tags(new HashSet<>())
            .build();

        if (discussion.getTags() == null) {
            return new ResponseEntity<>(HttpStatus.BAD_REQUEST);
        }

        if (!request.getTags().isEmpty()) {
            discussion.getTags().addAll(
                request.getTags().stream()
                .map(tagDTO -> tagService.findByTitle(tagDTO.getTitle()))
                .toList()
            );
        }

        PollData pollData = PollData.builder()
            .title(discussion.getTitle())
            .pollOption(new HashSet<>())
            .expirationDate(request.getExpirationPollDate())
            .build();

        List<PollPageDTO> pollPages = new ArrayList<>();
        for (PollPageDTO pollPageDTO : request.getVotingPage().getPollPage()) {

            List<PollOptionData> pollOptionData = pollPageDTO.getPollOptions().stream()
                .map(pollOptionMapper::mapFromPollOptionDTO)
                .toList();

            pollPages.add(new PollPageDTO(pollOptionData.stream()
                .map(pollOptionMapper::mapFromPollOptionData)
                .collect(Collectors.toSet())));
        }

        DiscussionCreationInfo discussionCreationInfo = DiscussionCreationInfo.builder()
            .discussion(discussion)
            .poll(pollData)
            .pages(pollPages.stream()
                .map(pollPageMapper::mapFromPollPageDTO)
                .collect(Collectors.toList()))
            .build();

        discussionService.create(userId, discussionCreationInfo);
        return new ResponseEntity<>(HttpStatus.CREATED);
    }

    @Override
    public Page<DiscussionDTO> findByTag(@PathVariable String tagName, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<DiscussionData> pageOfDiscussions = feedService.findByTag(tagName, pageable);
        return pageOfDiscussions.map(fillDiscussionService::completeDiscussion);
    }

    @Override
    public DiscussionDTO findById(@PathVariable Long discussionId) {
        DiscussionData discussionData = discussionService.findById(discussionId);
        return fillDiscussionService.completeDiscussion(discussionData);
    }

    @Override
    public ResponseEntity<ReactionsDTO> react(Long discussionId, ReactionEnum reaction) {
        Long userId = userAuthService.getUserId();

        ReactionsDTO reactionsDTO = reactionsMapper.mapToDTO(discussionReactionService.react(discussionId, userId, reaction));

        return new ResponseEntity<>(reactionsDTO, HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteDiscussion(Long discussionId) {
        Long userId = userAuthService.getUserId();

        discussionService.delete(discussionId, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteTag(Long discussionId, TagDTO tag) {
        Long userId = userAuthService.getUserId();

        TagData tagData = tagMapper.mapFromTagDTO(tag);
        discussionTagService.deleteTagFromDiscussion(discussionId, tagData, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public Page<DiscussionDTO> getDiscussionsByUser(Long userId, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<DiscussionData> pageOfDiscussions = feedService.getDiscussionByUser(userId, pageable);
        return pageOfDiscussions.map(fillDiscussionService::completeDiscussion);
    }

    @Override
    public Page<DiscussionFeedDTO> findByTitle(String title, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<DiscussionData> resultOfSearch = discussionService.findByTitle(title, pageable);
        return resultOfSearch.map(fillDiscussionService::completeDiscussionFeed);
    }

}
