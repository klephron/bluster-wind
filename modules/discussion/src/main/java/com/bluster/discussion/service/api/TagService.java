package com.bluster.discussion.service.api;

import com.bluster.discussion.model.TagData;
import com.bluster.discussion.model.dto.TagDTO;

public interface TagService {

    TagData findByTitle(TagDTO title);

    void saveTag(TagData tagEntity);
}
