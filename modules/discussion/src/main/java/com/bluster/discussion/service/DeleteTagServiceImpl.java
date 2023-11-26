package com.bluster.discussion.service;

import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.tag.repository.TagRepository;
import com.bluster.discussion.service.api.AccessValidatorService;
import com.bluster.poll.exception.NoAccessException;
import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.tag.exception.TagNotFoundException;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.tag.model.TagData;
import com.bluster.discussion.service.api.DiscussionTagService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class DeleteTagServiceImpl implements DiscussionTagService {

    private final DiscussionRepository discussionRepository;
    private final AccessValidatorService accessValidatorService;
    private final TagRepository tagRepository;

    @Override
    @Transactional
    public void deleteTagFromDiscussion(Long discussionId, TagData tag, Long userId) {
        DiscussionData discussion = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        if (!accessValidatorService.checkAccessToDiscussion(discussionId, userId)) {
            throw new NoAccessException();
        }

        if (!tagRepository.existsByTitle(tag.getTitle())) {
            throw new TagNotFoundException(tag.getTitle());
        }

        if (!accessValidatorService.checkAccessToDiscussion(discussionId, userId)) {
            throw new NoAccessException();
        }

        discussion.getTags().remove(
            tagRepository.findByTitle(tag.getTitle()).orElseThrow(
                () -> new TagNotFoundException(tag.getTitle())
            )
        );

        discussionRepository.save(discussion);
    }
}
