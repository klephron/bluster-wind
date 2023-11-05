package com.bluster.discussion.model.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.util.Set;

import static com.bluster.discussion.model.dto.PollDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Poll")
@JsonPropertyOrder({
    TITLE_PROPERTY, POLL_OPTION_PROPERTY, VOTE_INFO_PROPERTY
})
public class PollDTO {

    public static final String TITLE_PROPERTY = "title";
    private String title;

    public static final String POLL_OPTION_PROPERTY = "pollOption";
    private Set<PollOptionDTO> pollOption;

    public static final String VOTE_INFO_PROPERTY = "voteInfo";
    public PollVoteInfoDTO voteInfo;

    @JsonProperty(VOTE_INFO_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public PollVoteInfoDTO getVoteInfo() {
        return voteInfo;
    }

    @JsonProperty(VOTE_INFO_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setVoteInfo(PollVoteInfoDTO voteInfo) {
        this.voteInfo = voteInfo;
    }

    @JsonProperty(TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public String getTitle() {
        return title;
    }

    @JsonProperty(TITLE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setTitle(String title) {
        this.title = title;
    }

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Set<PollOptionDTO> getPollOption() {
        return pollOption;
    }

    @JsonProperty(POLL_OPTION_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPollOption(Set<PollOptionDTO> pollOption) {
        this.pollOption = pollOption;
    }
}
