package com.bluster.discussion.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import static com.bluster.discussion.controller.model.CommentCreateDTO.*;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@Builder
@NoArgsConstructor
@JsonTypeName("CommentCreate")
@JsonPropertyOrder({
    TEXT_PROPERTY, PARENT_COMMENT_ID_PROPERTY
})
public class CommentCreateDTO {
    public static final String TEXT_PROPERTY = "text";
    private String text;

    public static final String PARENT_COMMENT_ID_PROPERTY = "parentCommentId";
    private Long parentCommentId;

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
}
