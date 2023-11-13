package com.bluster.discussion.controller.model;

import com.fasterxml.jackson.annotation.*;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Set;

import static com.bluster.discussion.controller.model.DiscussionDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Discussion")
@JsonPropertyOrder({
    ID_PROPERTY, TITLE_PROPERTY, TEXT_PROPERTY, CREATE_DATE_PROPERTY, POLL_PROPERTY, TAGS_PROPERTY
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

    public static final String POLL_PROPERTY = "poll";
    private PollDTO poll;

    public static final String TAGS_PROPERTY = "tags";
    private Set<TagDTO> tags;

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

    @JsonProperty(POLL_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPoll(PollDTO poll) {
        this.poll = poll;
    }

    @JsonProperty(TAGS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setTags(Set<TagDTO> tags) {
        this.tags = tags;
    }

    @JsonProperty(POLL_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public PollDTO getPoll() {
        return poll;
    }

    @JsonProperty(TAGS_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Set<TagDTO> getTags() {
        return tags;
    }
}
