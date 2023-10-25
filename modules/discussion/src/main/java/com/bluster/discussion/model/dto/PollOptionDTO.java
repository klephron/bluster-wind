package com.bluster.discussion.model.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import static com.bluster.discussion.model.dto.PollOptionDTO.POLL_OPTION_PROPERTY;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("PollOption")
@JsonPropertyOrder({
    POLL_OPTION_PROPERTY
})
public class PollOptionDTO {

    public static final String POLL_OPTION_PROPERTY = "title";
    private String title;

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getTitle() {
        return title;
    }

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setTitle(String title) {
        this.title = title;
    }
}
