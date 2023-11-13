package com.bluster.discussion.service.api;

import com.bluster.discussion.model.TagData;

import java.util.List;

public interface TagService {

    TagData findByTitle(String title);

    List<TagData> findAllTags();

    void createTag(TagData tag);

    void deleteTag(String title);
}
