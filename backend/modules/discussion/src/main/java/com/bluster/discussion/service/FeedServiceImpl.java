package com.bluster.discussion.service;

import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.service.api.FeedService;
import com.bluster.tag.exception.TagNotFoundException;
import com.bluster.tag.model.TagData;
import com.bluster.tag.repository.TagRepository;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FeedServiceImpl implements FeedService {

    private final DiscussionRepository discussionRepository;
    private final UserRepository userRepository;
    private final TagRepository tagRepository;

    @Override
    @Transactional(readOnly = true)
    public Page<DiscussionData> getPageOfDiscussions(Pageable pageable) {
        return discussionRepository.findAllByOrderByCreatedDateDesc(pageable);
    }

    @Override
    @Transactional
    public Page<DiscussionData> getSubscriptionFeed(Pageable pageable, Long id) {
        UserData user = userRepository.findById(id)
            .orElseThrow(() -> new UserNotFoundException(id));

        List<Long> followingIds = user.getFollowings().stream()
            .map(fol -> fol.getFollowing().getId())
            .collect(Collectors.toList());

        return discussionRepository.findByFollowingIds(followingIds, pageable);
    }

    @Override
    @Transactional(readOnly = true)
    public Page<DiscussionData> getDiscussionByUser(Long userId, Pageable pageable) {
        if (!userRepository.existsById(userId)) {
            throw new UserNotFoundException(userId);
        }

        return discussionRepository.findAllByUserIdOrderByCreatedDateDesc(userId, pageable);
    }

    @Override
    @Transactional
    public Page<DiscussionData> findByTag(String tagName, Pageable pageable) {
        TagData tagData = tagRepository.findByTitle(tagName)
            .orElseThrow(() -> new TagNotFoundException(tagName));
        return discussionRepository.findByTagsTitleOrderByCreatedDateDesc(tagName, pageable);
    }
}
