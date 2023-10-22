package com.bluster.discussion.service;

import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.repository.TagRepository;
import com.bluster.discussion.service.api.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class TagServiceImpl implements TagService {

    private final TagRepository tagRepository;

    @Override
    @Transactional
    public TagData findByTitle(TagDTO title) {
        return tagRepository.findByTitle(title.getTitle());
    }
}
