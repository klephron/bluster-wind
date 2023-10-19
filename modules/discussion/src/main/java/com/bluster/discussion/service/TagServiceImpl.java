package com.bluster.discussion.service;

import com.bluster.discussion.model.TagEntity;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.repository.TagRepository;
import com.bluster.discussion.service.api.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


@Service
@Transactional
@RequiredArgsConstructor
public class TagServiceImpl implements TagService {

    private final TagRepository tagRepository;

    @Override
    public TagEntity findByTitle(TagDTO title) {
        return tagRepository.findByTitle(title.getTitle());
    }

    @Override
    public void saveTag(TagEntity tagEntity) {
        tagRepository.save(tagEntity);
    }
}
