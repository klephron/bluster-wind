package com.bluster.discussion.controller.model;

import com.bluster.poll.controller.model.PollDTO;
import com.bluster.poll.model.enums.DiscussionDesignEnum;
import com.bluster.tag.controller.model.TagDTO;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Set;

import static com.bluster.discussion.controller.model.DiscussionDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Discussion")
@JsonPropertyOrder({
    ID_PROPERTY, TITLE_PROPERTY, TEXT_PROPERTY, CREATE_DATE_PROPERTY, DESIGN_PROPERTY, TAGS_PROPERTY, COUNT_LIKES_PROPERTY, COMMENTS_PROPERTY, WATCH_COUNT_PROPERTY
})
public class DiscussionDTO {

    public static final String ID_PROPERTY = "id";
    private Long id;

    public static final String TITLE_PROPERTY = "title";
    private String title;

    public static final String TEXT_PROPERTY = "text";
    private String text;

    public static final String CREATE_DATE_PROPERTY = "createdDate";
    private OffsetDateTime createdDate;

    public static final String DESIGN_PROPERTY = "discussionDesign";
    public DiscussionDesignEnum design;

    public static final String POLL_PROPERTY = "poll";
    private PollDTO poll;

    public static final String COUNT_LIKES_PROPERTY = "countLikes";
    private Integer countLikes;

    public static final String COMMENTS_PROPERTY = "comments";
    private List<CommentDTO> comments;

    public static final String WATCH_COUNT_PROPERTY = "watchCount";
    private Integer watchCount;

    public static final String TAGS_PROPERTY = "tags";
    private Set<TagDTO> tags;

    @JsonProperty(POLL_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public PollDTO getPoll() {
        return poll;
    }

    @JsonProperty(POLL_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPoll(PollDTO poll) {
        this.poll = poll;
    }

    @JsonProperty(COUNT_LIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Integer getCountLikes() {
        return countLikes;
    }

    @JsonProperty(COUNT_LIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCountLikes(Integer countLikes) {
        this.countLikes = countLikes;
    }

    @JsonProperty(COMMENTS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public List<CommentDTO> getComments() {
        return comments;
    }

    @JsonProperty(COMMENTS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setComments(List<CommentDTO> comments) {
        this.comments = comments;
    }

    @JsonProperty(WATCH_COUNT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Integer getWatchCount() {
        return watchCount;
    }

    @JsonProperty(WATCH_COUNT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setWatchCount(Integer watchCount) {
        this.watchCount = watchCount;
    }

    @JsonProperty(ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Long getId() {
        return id;
    }

    @JsonProperty(TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getTitle() {
        return title;
    }

    @JsonProperty(TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getText() {
        return text;
    }

    @JsonProperty(CREATE_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "2023-11-04T02:40:09.604740800+00:00")
    public OffsetDateTime getCreatedDate() {
        return createdDate;
    }

    @JsonProperty(DESIGN_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "BLACK")
    public DiscussionDesignEnum getDesign() {
        return design;
    }

    @JsonProperty(ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setId(Long id) {
        this.id = id;
    }

    @JsonProperty(TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setTitle(String title) {
        this.title = title;
    }

    @JsonProperty(TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setText(String text) {
        this.text = text;
    }

    @JsonProperty(CREATE_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCreatedDate(String createdDate) {
        this.createdDate = OffsetDateTime.parse(createdDate, DateTimeFormatter.ISO_OFFSET_DATE_TIME);
    }

    @JsonProperty(DESIGN_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setDesign(DiscussionDesignEnum design) {
        this.design = design;
    }

    @JsonProperty(TAGS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setTags(Set<TagDTO> tags) {
        this.tags = tags;
    }

    @JsonProperty(TAGS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Set<TagDTO> getTags() {
        return tags;
    }
}
