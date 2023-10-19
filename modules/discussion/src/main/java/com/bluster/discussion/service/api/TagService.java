package com.bluster.discussion.service.api;

import com.bluster.discussion.model.TagEntity;
import com.bluster.discussion.model.dto.TagDTO;

public interface TagService {

    TagEntity findByTitle(TagDTO title);

    void saveTag(TagEntity tagEntity);
}
