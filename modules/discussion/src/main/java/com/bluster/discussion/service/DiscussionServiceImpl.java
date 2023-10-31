package com.bluster.discussion.service;

import com.bluster.discussion.mapper.DiscussionMapper;
import com.bluster.discussion.mapper.PollOptionMapper;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.PollData;
import com.bluster.discussion.model.PollOptionData;
import com.bluster.discussion.model.dto.DiscussionCreateDto;
import com.bluster.discussion.model.dto.DiscussionDTO;
import com.bluster.discussion.model.dto.PollOptionDTO;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.repository.PollOptionRepository;
import com.bluster.discussion.service.api.DiscussionService;
import com.bluster.discussion.service.api.PollService;
import com.bluster.discussion.service.api.TagService;
import com.bluster.security.UserDetailsImpl;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class DiscussionServiceImpl implements DiscussionService {

    private final DiscussionRepository discussionRepository;
    private final PollService pollService;
    private final TagService tagService;
    private final PollOptionRepository pollOptionRepository;
    private final PollOptionMapper pollOptionMapper;
    private final DiscussionMapper discussionMapper;
    private final UserRepository userRepository;

    @Override
    @Transactional
    public void createDiscussionWithPoll(DiscussionCreateDto data) {

        PollData pollData = PollData.builder()
            .title(data.getPollTitle())
            .pollOption(new HashSet<>())
            .build();

        pollData = pollService.savePoll(pollData);

        for (PollOptionDTO option : data.getPollOptions()) {
            PollOptionData pollOption = pollOptionMapper.mapFromPollOptionDTO(option);
            pollOption.setPoll(pollData);
            pollOptionRepository.save(pollOption);
            pollData.getPollOption().add(pollOption);
        }

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        UserDetailsImpl userDetails = (UserDetailsImpl) authentication.getPrincipal();
        Long userId = userDetails.getUser().getId();
        @NonNull Optional<UserData> user = userRepository.findById(userId);


        DiscussionData discussionData = DiscussionData.builder()
            .title(data.getDiscussionTitle())
            .text(data.getDiscussionText())
            .poll(pollData)
            .user(user.get())
            .tags(new HashSet<>())
            .build();

        assert discussionData.getTags() != null;
        discussionData.getTags().addAll(data.getTags().stream()
            .map(tagService::findByTitle)
            .toList());
        discussionRepository.save(discussionData);
    }

    @Override
    @Transactional
    public Page<DiscussionDTO> findByTag(String tagName, Pageable pageable) {
        Page<DiscussionData> discussionData = discussionRepository.findByTagsTitleOrderByCreatedDateDesc(tagName, pageable);
        return discussionData.map(discussionMapper::mapFromDiscussionData);
    }

    @Override
    @Transactional
    public Page<DiscussionDTO> getPageOfDiscussions(Pageable pageable) {
        Page<DiscussionData> discussionData = discussionRepository.findAllByOrderByCreatedDateDesc(pageable);
        return discussionData.map(discussionMapper::mapFromDiscussionData);
    }

}
