package com.bluster.discussion.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.util.Set;

import static com.bluster.discussion.controller.model.PollPageDTO.*;

@ToString
@EqualsAndHashCode
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("PollPage")
@JsonPropertyOrder({
    POLL_OPTION_PROPERTY
})
public class PollPageDTO {

    public static final String POLL_OPTION_PROPERTY = "pollOptions";
    private Set<PollOptionDTO> pollOptions;

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Set<PollOptionDTO> getPollOptions() {
        return pollOptions;
    }

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPollOptions(Set<PollOptionDTO> pollOptions) {
        this.pollOptions = pollOptions;
    }
}
