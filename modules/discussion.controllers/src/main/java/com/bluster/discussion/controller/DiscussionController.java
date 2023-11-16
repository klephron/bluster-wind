package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.DiscussionApi;
import com.bluster.discussion.controller.mapper.DiscussionMapper;
import com.bluster.discussion.controller.mapper.PollOptionMapper;
import com.bluster.discussion.controller.mapper.ReactionsMapper;
import com.bluster.discussion.controller.mapper.TagMapper;
import com.bluster.discussion.controller.model.DiscussionCreateDto;
import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.controller.model.ReactionsDTO;
import com.bluster.discussion.controller.model.TagDTO;
import com.bluster.discussion.controller.service.FillDiscussionService;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.discussion.service.api.TagService;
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

import java.util.HashSet;
import java.util.List;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class DiscussionController implements DiscussionApi {

    private final DiscussionService discussionService;
    private final FillDiscussionService fillDiscussionService;
    private final UserAuthService userAuthService;
    private final TagService tagService;
    private final PollOptionMapper pollOptionMapper;
    private final TagMapper tagMapper;
    private final ReactionsMapper reactionsMapper;
    private final DiscussionMapper discussionMapper;

    @Override
    public ResponseEntity<Void> createDiscussionWithPoll(@RequestBody DiscussionCreateDto request) {
        Long userId = userAuthService.getUserId();

        DiscussionData discussion = DiscussionData.builder()
            .title(request.getDiscussionTitle())
            .text(request.getDiscussionText())
            .tags(new HashSet<>())
            .build();

        assert discussion.getTags() != null;
        discussion.getTags().addAll(request.getTags().stream()
            .map(tagDTO -> tagService.findByTitle(tagDTO.getTitle()))
            .toList());

        PollData poll = PollData.builder()
            .title(discussion.getTitle())
            .discussion(discussion)
            .pollOption(new HashSet<>())
            .expirationDate(request.getExpirationPollDate())
            .design(request.getPollDesign())
            .build();

        List<PollOptionData> pollOptions = request.getPollOptions().stream()
            .map(pollOptionMapper::mapFromPollOptionDTO).toList();

        discussionService.createDiscussionWithPoll(userId, discussion, poll, pollOptions);
        return new ResponseEntity<>(HttpStatus.CREATED);
    }

    @Override
    public Page<DiscussionDTO> findByTag(@PathVariable String tagName, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<DiscussionData> pageOfDiscussions = discussionService.findByTag(tagName, pageable);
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

        ReactionsDTO reactionsDTO = reactionsMapper.mapToDTO(discussionService.react(discussionId, userId, reaction));

        return new ResponseEntity<>(reactionsDTO, HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteDiscussion(Long discussionId) {
        Long userId = userAuthService.getUserId();

        discussionService.deleteDiscussion(discussionId, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteTag(Long discussionId, TagDTO tag) {
        Long userId = userAuthService.getUserId();

        TagData tagData = tagMapper.mapFromTagDTO(tag);
        discussionService.deleteTag(discussionId, tagData, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public Page<DiscussionDTO> getDiscussionsByUser(Long userId, int page, int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<DiscussionData> pageOfDiscussions = discussionService.getDiscussionByUser(userId, pageable);
        return pageOfDiscussions.map(discussionMapper::mapFromDiscussionData);
    }

}
