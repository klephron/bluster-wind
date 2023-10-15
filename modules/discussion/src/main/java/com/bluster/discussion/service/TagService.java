package com.bluster.discussion.service;

import com.bluster.discussion.model.TagEntity;
import com.bluster.discussion.repository.TagRepository;
import com.bluster.discussion.service.api.TagServiceApi;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class TagService implements TagServiceApi {
  private final TagRepository tagRepository;

  @Override
  public TagEntity findByTitle(TagEntity title) {
    return tagRepository.findByTitle(title.getTitle());
  }

  @Override
  public void saveTag(TagEntity tagEntity) {
    tagRepository.save(tagEntity);
  }
}
