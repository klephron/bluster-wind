package com.bluster.discussion.service.api;

import com.bluster.discussion.model.dto.TagDTO;

import java.util.List;

public interface TagService {

    TagDTO findByTitle(String title);

    List<TagDTO> getAllTags();

    void createTag(TagDTO tag);

    void deleteTag(String title);
}
