package com.bluster.discussion.service.api;

import com.bluster.discussion.model.TagEntity;

public interface TagServiceApi {

  TagEntity findByTitle(TagEntity title);
  void saveTag(TagEntity tagEntity);
}
