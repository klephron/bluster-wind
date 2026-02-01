package com.bluster.discussion.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import java.time.OffsetDateTime;

import static com.bluster.discussion.controller.model.CommentDTO.*;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@Builder
@NoArgsConstructor
@JsonTypeName("Comment")
@JsonPropertyOrder({
    ID_PROPERTY, TEXT_PROPERTY, PARENT_COMMENT_ID_PROPERTY, USER_ID_PROPERTY, CREATED_BY_PROPERTY, COUNT_LIKES_PROPERTY,
    COUNT_DISLIKES_PROPERTY, CREATED_DATE
})
public class CommentDTO {

    public static final String ID_PROPERTY = "id";
    private Long id;

    public static final String TEXT_PROPERTY = "text";
    private String text;

    public static final String PARENT_COMMENT_ID_PROPERTY = "parentCommentId";
    private Long parentCommentId;

    public static final String USER_ID_PROPERTY = "userId";
    private Long userId;

    public static final String CREATED_BY_PROPERTY = "createdBy";
    private String createdBy;

    public static final String COUNT_LIKES_PROPERTY = "countLikes";
    private Long countLikes;

    public static final String COUNT_DISLIKES_PROPERTY = "countDislikes";
    private Long countDislikes;

    public static final String CREATED_DATE = "createdDate";
    private OffsetDateTime createdDate;


    @JsonProperty(COUNT_LIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Long getCountLikes() {
        return countLikes;
    }

    @JsonProperty(COUNT_LIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCountLikes(Long countLikes) {
        this.countLikes = countLikes;
    }

    @JsonProperty(COUNT_DISLIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Long getCountDislikes() {
        return countDislikes;
    }

    @JsonProperty(COUNT_DISLIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCountDislikes(Long countDislikes) {
        this.countDislikes = countDislikes;
    }

    @JsonProperty(TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getText() {
        return text;
    }

    @JsonProperty(TEXT_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setText(String text) {
        this.text = text;
    }

    @JsonProperty(PARENT_COMMENT_ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Long getParentCommentId() {
        return parentCommentId;
    }

    @JsonProperty(PARENT_COMMENT_ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setParentCommentId(Long parentCommentId) {
        this.parentCommentId = parentCommentId;
    }

    @JsonProperty(CommentDTO.ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Long getId() {
        return id;
    }

    @JsonProperty(CommentDTO.ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setId(Long id) {
        this.id = id;
    }

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Long getUserId() {
        return userId;
    }

    @JsonProperty(USER_ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setUserId(Long userId) {
        this.userId = userId;
    }

    @JsonProperty(CREATED_BY_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "JhonD", description = "this field equals \"me\" when its own comment")
    public String getCreatedBy() {
        return createdBy;
    }

    @JsonProperty(CREATED_BY_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }

    @JsonProperty(CREATED_DATE)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    @Schema(example = "1705325486.994758000")
    public OffsetDateTime getCreatedDate() {
        return createdDate;
    }

    @JsonProperty(CREATED_DATE)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCreatedDate(OffsetDateTime createdDate) {
        this.createdDate = createdDate;
    }
}
