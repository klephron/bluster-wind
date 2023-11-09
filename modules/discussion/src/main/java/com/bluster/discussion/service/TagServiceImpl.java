package com.bluster.discussion.service;

import com.bluster.discussion.mapper.TagMapper;
import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.exception.NoAccessException;
import com.bluster.discussion.exception.TagNotFoundException;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.discussion.repository.TagRepository;
import com.bluster.discussion.service.api.AccessValidatorService;
import com.bluster.discussion.service.api.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class TagServiceImpl implements TagService {

    private final TagRepository tagRepository;
    private final AccessValidatorService accessValidatorService;
    private final DiscussionRepository discussionRepository;
    private final TagMapper tagMapper;

    @Override
    @Transactional
    public TagData findByTitle(TagDTO title) {
        return tagRepository.findByTitle(title.getTitle());
    }

    @Override
    public List<TagDTO> findAllTags() {
        return tagRepository.findAll().stream().map(tagMapper::mapFromTagDTO).toList();
    }

    @Override
    @Transactional
    public void deleteTag(Long discussionId, TagDTO tag, Long userId) {
        DiscussionData discussion = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        if(!tagRepository.existsByTitle(tag.getTitle())) {
            throw new TagNotFoundException(tag.getTitle());
        }

        if(!accessValidatorService.checkAccessToDiscussion(discussionId, userId)) {
            throw new NoAccessException();
        }

        discussion.getTags().remove(findByTitle(tag));
        discussionRepository.save(discussion);
    }
}
