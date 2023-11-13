package com.bluster.discussion.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import static com.bluster.discussion.controller.model.ReactionsDTO.*;

@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString
@EqualsAndHashCode
@JsonTypeName("ReactionsDTO")
@JsonPropertyOrder({
    UPVOTES_PROPERTY, DOWNVOTES_PROPERTY
})
public class ReactionsDTO {

    public static final String UPVOTES_PROPERTY = "upvotes";
    private Long upvotes;

    public static final String DOWNVOTES_PROPERTY = "downvotes";
    private Long downvotes;

    @JsonProperty(UPVOTES_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "10")
    public Long getUpvotes() {
        return this.upvotes;
    }

    @JsonProperty(UPVOTES_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setUpvotes(Long upvotes) {
        this.upvotes = upvotes;
    }

    @JsonProperty(DOWNVOTES_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "5")
    public Long getDownvotes() {
        return downvotes;
    }

    @JsonProperty(DOWNVOTES_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setDownvotes(Long downvotes) {
        this.downvotes = downvotes;
    }
}
