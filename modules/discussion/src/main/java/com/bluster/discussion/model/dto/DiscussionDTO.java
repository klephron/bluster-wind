package com.bluster.discussion.model.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.Set;

@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor
public class DiscussionDTO {

    private String discussionTitle;

    private String discussionText;

    private String pollTitle;

    private Set<PollOptionDTO> pollOptions;

    private Set<TagDTO> tags;
}
