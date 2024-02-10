package com.bluster.discussion.controller.model;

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

import static com.bluster.discussion.controller.model.DiscussionFeedDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("DiscussionFeed")
@JsonPropertyOrder({
    ID_PROPERTY, TITLE_PROPERTY, TEXT_PROPERTY, CREATED_BY_PROPERTY, USER_ID_PROPERTY, CREATE_DATE_PROPERTY,
    DESIGN_PROPERTY, IS_POLL_INSIDE_PROPERTY, TAGS_PROPERTY, COUNT_LIKES_PROPERTY, COUNT_OF_COMMENTS_PROPERTY,
    COMMENTS_PROPERTY, WATCH_COUNT_PROPERTY
})
public class DiscussionFeedDTO {

    public static final String ID_PROPERTY = "discussionId";
    private Long id;

    public static final String TITLE_PROPERTY = "title";
    private String title;

    public static final String TEXT_PROPERTY = "text";
    private String text;

    public static final String CREATED_BY_PROPERTY = "createdBy";
    private String createdBy;

    public static final String USER_ID_PROPERTY = "userId";
    private Long userId;

    public static final String CREATE_DATE_PROPERTY = "createdDate";
    private OffsetDateTime createdDate;

    public static final String DESIGN_PROPERTY = "discussionDesign";
    private DiscussionDesignEnum design;

    public static final String IS_POLL_INSIDE_PROPERTY = "isPollInside";
    private Boolean isPollInside;

    public static final String COUNT_LIKES_PROPERTY = "countLikes";
    private Integer countLikes;

    public static final String COUNT_OF_COMMENTS_PROPERTY = "countOfComments";
    private Long countOfComments;

    public static final String COMMENTS_PROPERTY = "comments";
    private List<CommentDTO> comments;

    public static final String WATCH_COUNT_PROPERTY = "watchCount";
    private Integer watchCount;

    public static final String TAGS_PROPERTY = "tags";
    private Set<TagDTO> tags;

    @JsonProperty(COUNT_LIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "518")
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
    @Schema(example = "32668")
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
    @Schema(example = "314")
    public Long getId() {
        return id;
    }

    @JsonProperty(TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "TitleOfDiscussion")
    public String getTitle() {
        return title;
    }

    @JsonProperty(TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "Some text of discussion")
    public String getText() {
        return text;
    }

    @JsonProperty(TAGS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Set<TagDTO> getTags() {
        return tags;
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

    @JsonProperty(IS_POLL_INSIDE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "true")
    public Boolean getPollInside() {
        return isPollInside;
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

    @JsonProperty(IS_POLL_INSIDE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPollInside(Boolean pollInside) {
        isPollInside = pollInside;
    }

    @JsonProperty(CREATED_BY_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "MyUniqueUsername", description = "this field equals \"me\" when its own discussion")
    public String getCreatedBy() {
        return createdBy;
    }

    @JsonProperty(CREATED_BY_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }

    @JsonProperty(CREATE_DATE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCreatedDate(OffsetDateTime createdDate) {
        this.createdDate = createdDate;
    }

    @JsonProperty(COUNT_OF_COMMENTS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "32")
    public Long getCountOfComments() {
        return countOfComments;
    }

    @JsonProperty(COUNT_OF_COMMENTS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCountOfComments(Long countOfComments) {
        this.countOfComments = countOfComments;
    }

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "85")
    public Long getUserId() {
        return userId;
    }

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setUserId(Long userId) {
        this.userId = userId;
    }
}
