package com.bluster.discussion.controller.model;

import com.bluster.poll.controller.model.PollOptionDTO;
import com.bluster.poll.model.enums.DiscussionDesignEnum;
import com.bluster.tag.controller.model.TagDTO;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashSet;
import java.util.Set;

import static com.bluster.discussion.controller.model.DiscussionCreateDTO.*;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("DiscussionCreate")
@JsonPropertyOrder({
    DISCUSSION_TITLE_PROPERTY, DISCUSSION_TEXT_PROPERTY, DISCUSSION_DESIGN_PROPERTY, POLL_OPTIONS_PROPERTY,
    DISCUSSION_DESIGN_PROPERTY, TAGS_PROPERTY, EXPIRATION_POLL_DATE_PROPERTY
})
public class DiscussionCreateDTO {

    public static final String DISCUSSION_TITLE_PROPERTY = "discussionTitle";
    private String discussionTitle;

    public static final String DISCUSSION_TEXT_PROPERTY = "discussionText";
    private String discussionText;

    public static final String DISCUSSION_DESIGN_PROPERTY = "discussionDesign";
    private DiscussionDesignEnum discussionDesign;

    public static final String EXPIRATION_POLL_DATE_PROPERTY = "expirationPollDate";
    private OffsetDateTime expirationPollDate;

    public static final String POLL_OPTIONS_PROPERTY = "pollOptions";
    private Set<PollOptionDTO> pollOptions;


    public static final String TAGS_PROPERTY = "tags";
    private Set<TagDTO> tags = new HashSet<>();

    @JsonProperty(EXPIRATION_POLL_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "2023-11-04T02:40:09.604740800+00:00")
    public OffsetDateTime getExpirationPollDate() {
        return expirationPollDate;
    }

    @JsonProperty(EXPIRATION_POLL_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setExpirationPollDate(String expirationPollDate) {
        this.expirationPollDate = OffsetDateTime.parse(expirationPollDate, DateTimeFormatter.ISO_OFFSET_DATE_TIME);
    }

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

    @JsonProperty(DISCUSSION_TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setDiscussionTitle(String discussionTitle) {
        this.discussionTitle = discussionTitle;
    }

    @JsonProperty(DISCUSSION_TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setDiscussionText(String discussionText) {
        this.discussionText = discussionText;
    }

    @JsonProperty(POLL_OPTIONS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPollOptions(Set<PollOptionDTO> pollOptions) {
        this.pollOptions = pollOptions;
    }

    @JsonProperty(TAGS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setTags(Set<TagDTO> tags) {
        this.tags = tags;
    }

    @JsonProperty(DISCUSSION_DESIGN_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "BLACK")
    public DiscussionDesignEnum getDiscussionDesign() {
        return discussionDesign;
    }

    @JsonProperty(DISCUSSION_DESIGN_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setDiscussionDesign(DiscussionDesignEnum discussionDesign) {
        this.discussionDesign = discussionDesign;
    }
}
