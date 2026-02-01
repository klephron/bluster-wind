package com.bluster.tag.service.api;

import com.bluster.tag.model.TagData;

import java.util.List;

public interface TagService {

    TagData findByTitle(String title);

    List<TagData> getAllTags();

    void createTag(TagData tag);

    void deleteTag(String title);
}
