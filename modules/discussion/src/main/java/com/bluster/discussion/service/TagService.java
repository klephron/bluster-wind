package com.bluster.discussion.service;

import com.bluster.discussion.model.TagData;
import com.bluster.discussion.repository.TagRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class TagService {
  private final TagRepository tagRepository;

  public TagData findByTitle(String title) {
    return tagRepository.findByTitle(title);
  }

  public void saveTag(TagData tagData) {
    tagRepository.save(tagData);
  }
}
