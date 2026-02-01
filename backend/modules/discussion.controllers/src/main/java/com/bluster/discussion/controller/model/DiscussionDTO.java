package com.bluster.discussion.controller.model;

import com.bluster.poll.controller.model.PollDTO;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.ToString;

@ToString
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Discussion")
public class DiscussionDTO extends DiscussionFeedDTO{

    public static final String POLL_PROPERTY = "poll";
    private PollDTO poll;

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
}
