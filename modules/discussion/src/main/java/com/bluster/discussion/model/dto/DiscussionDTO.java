package com.bluster.discussion.model.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.util.Set;

import static com.bluster.discussion.model.dto.DiscussionDTO.*;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("PollOptionDto")
@JsonPropertyOrder({
    DISCUSSION_TITLE_PROPERTY, DISCUSSION_TEXT_PROPERTY, POLL_TITLE_PROPERTY, POLL_OPTIONS_PROPERTY, TAGS_PROPERTY
})
public class DiscussionDTO {

    public static final String DISCUSSION_TITLE_PROPERTY = "discussionTitle";
    private String discussionTitle;

    public static final String DISCUSSION_TEXT_PROPERTY = "discussionText";
    private String discussionText;

    public static final String POLL_TITLE_PROPERTY = "pollTitle";
    private String pollTitle;

    public static final String POLL_OPTIONS_PROPERTY = "pollOptions";
    private Set<PollOptionDTO> pollOptions;

    public static final String TAGS_PROPERTY = "tags";
    private Set<TagDTO> tags;

    @JsonProperty(DISCUSSION_TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getDiscussionTitle() {
        return discussionTitle;
    }

    @JsonProperty(DISCUSSION_TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getDiscussionText() {
        return discussionText;
    }

    @JsonProperty(POLL_TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getPollTitle() {
        return pollTitle;
    }

    @JsonProperty(POLL_OPTIONS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Set<PollOptionDTO> getPollOptions() {
        return pollOptions;
    }

    @JsonProperty(TAGS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Set<TagDTO> getTags() {
        return tags;
    }
}
