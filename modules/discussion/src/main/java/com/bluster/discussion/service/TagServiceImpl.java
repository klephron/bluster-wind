package com.bluster.discussion.service;

import com.bluster.discussion.mapper.TagMapper;
import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.dto.TagDTO;
import com.bluster.discussion.repository.TagRepository;
import com.bluster.discussion.service.api.TagService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class TagServiceImpl implements TagService {

    private final TagRepository tagRepository;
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
}
