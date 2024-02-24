package com.bluster.poll.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.util.List;

import static com.bluster.poll.controller.model.PollVoteInfoDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("PollVoteInfo")
@JsonPropertyOrder({
    USER_VOTE_PROPERTY, POLL_EXPIRED_PROPERTY
})
public class PollVoteInfoDTO {

    public static final String USER_VOTE_PROPERTY = "voteOptions";
    private List<PollOptionDTO> voteOptions;

    public static final String POLL_EXPIRED_PROPERTY = "pollExpired";
    private boolean pollExpired = false;

    @JsonProperty(USER_VOTE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public List<PollOptionDTO> getVoteOptionsIds() {
        return voteOptions;
    }

    @JsonProperty(USER_VOTE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setVoteOptionsIds(List<PollOptionDTO> voteOptionsIds) {
        this.voteOptions = voteOptionsIds;
    }

    @JsonProperty(POLL_EXPIRED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Boolean isPollExpired() {
        return pollExpired;
    }

    @JsonProperty(POLL_EXPIRED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPollExpired(Boolean pollExpired) {
        this.pollExpired = pollExpired;
    }
}
