package com.bluster.discussion.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Set;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class DiscussionData {
  private String discussionTitle;
  private String discussionText;
  private String pollTitle;
  private Set<PollOptionData> pollOptionEntities;
  private Set<TagData> tags;
}
