package com.bluster.discussion.controller;

import com.bluster.discussion.controller.api.DiscussionApi;
import com.bluster.discussion.controller.mapper.DiscussionMapper;
import com.bluster.discussion.controller.mapper.PollOptionMapper;
import com.bluster.discussion.controller.mapper.ReactionsMapper;
import com.bluster.discussion.controller.mapper.TagMapper;
import com.bluster.discussion.controller.model.TagDTO;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.controller.model.DiscussionCreateDto;
import com.bluster.discussion.controller.model.DiscussionDTO;
import com.bluster.discussion.controller.model.ReactionsDTO;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.enums.ReactionEnum;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.discussion.service.api.TagService;
import com.bluster.security.UserDetailsImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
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
    private final DiscussionMapper discussionMapper;
    private final PollOptionMapper pollOptionMapper;
    private final TagService tagService;
    private final TagMapper tagMapper;
    private final ReactionsMapper reactionsMapper;

    @Override
    public ResponseEntity<Void> createDiscussionWithPoll(@RequestBody DiscussionCreateDto request) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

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
        Page<DiscussionData> pageOfDiscussions =  discussionService.findByTag(tagName, pageable);
        return pageOfDiscussions.map(discussionMapper::mapFromDiscussionData);
    }

    @Override
    public ResponseEntity<ReactionsDTO> react(Long discussionId, ReactionEnum reaction) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        ReactionsDTO reactionsDTO = reactionsMapper.mapToDTO(discussionService.react(discussionId, userId, reaction));

        return new ResponseEntity<>(reactionsDTO, HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteDiscussion(Long discussionId) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

        discussionService.deleteDiscussion(discussionId, userId);
        return new ResponseEntity<>(HttpStatus.OK);
    }

    @Override
    public ResponseEntity<Void> deleteTag(Long discussionId, TagDTO tag) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();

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
