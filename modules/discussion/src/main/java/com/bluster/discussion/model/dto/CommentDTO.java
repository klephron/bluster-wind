package com.bluster.discussion.model.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;
import lombok.ToString;

import static com.bluster.discussion.model.dto.CommentDTO.*;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Comment")
@JsonPropertyOrder({
    ID_PROPERTY, TEXT_PROPERTY, PARENT_COMMENT_ID_PROPERTY, COUNT_LIKES_PROPERTY, COUNT_DISLIKES_PROPERTY
})
public class CommentDTO {

    public static final String ID_PROPERTY = "id";
    private Long id;

    public static final String TEXT_PROPERTY = "text";
    private String text;

    public static final String PARENT_COMMENT_ID_PROPERTY = "parentCommentId";
    private Long parentCommentId;

    public static final String COUNT_LIKES_PROPERTY = "countLikes";
    private Integer countLikes;

    public static final String COUNT_DISLIKES_PROPERTY = "countDislikes";
    private Integer countDislikes;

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

    @JsonProperty(COUNT_DISLIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Integer getCountDislikes() {
        return countDislikes;
    }

    @JsonProperty(COUNT_DISLIKES_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setCountDislikes(Integer countDislikes) {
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
}
