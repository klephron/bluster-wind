package com.bluster.discussion.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class DiscussionRequest {
  private String discussionTitle;
  private String discussionText;
  private String pollTitle;
  private List<String> pollOptions;
  private List<String> tags;
}
