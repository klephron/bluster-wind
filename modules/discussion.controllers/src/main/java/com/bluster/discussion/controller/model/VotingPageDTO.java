package com.bluster.discussion.controller.model;

import com.bluster.poll.controller.model.PollPageDTO;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.util.ArrayList;
import java.util.List;

import static com.bluster.discussion.controller.model.VotingPageDTO.POLL_OPTION_PROPERTY;

@NoArgsConstructor
@AllArgsConstructor
@Builder
@ToString
@EqualsAndHashCode
@JsonTypeName("VotingPage")
@JsonPropertyOrder({
    POLL_OPTION_PROPERTY
})
public class VotingPageDTO {

    public static final String POLL_OPTION_PROPERTY = "pollPage";
    private List<PollPageDTO> pollPage = new ArrayList<>();

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public List<PollPageDTO> getPollPage() {
        return pollPage;
    }

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPollPage(List<PollPageDTO> pollPage) {
        this.pollPage = pollPage;
    }
}
