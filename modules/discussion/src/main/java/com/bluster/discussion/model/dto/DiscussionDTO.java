package com.bluster.discussion.model.dto;

import com.bluster.discussion.model.PollOptionEntity;
import com.bluster.discussion.model.TagEntity;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Set;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class DiscussionDTO {
  private String discussionTitle;
  private String discussionText;
  private String pollTitle;
  private Set<PollOptionEntity> pollOptionEntities;
  private Set<TagEntity> tags;
}
