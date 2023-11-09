package com.bluster.discussion.service.api;

import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.dto.TagDTO;

import java.util.List;

public interface TagService {

    TagData findByTitle(TagDTO title);

    List<TagDTO> findAllTags();

    void deleteTag(Long discussionId, TagDTO tag, Long userId);
}
