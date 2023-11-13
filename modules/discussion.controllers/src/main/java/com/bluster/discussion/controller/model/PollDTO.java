package com.bluster.discussion.controller.model;

import com.bluster.discussion.model.enums.PollDesignEnum;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.util.Set;

import static com.bluster.discussion.controller.model.PollDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Poll")
@JsonPropertyOrder({
    ID_PROPERTY, POLL_OPTION_PROPERTY, VOTE_INFO_PROPERTY, DESIGN_PROPERTY
})
public class PollDTO {

    public static final String ID_PROPERTY = "id";
    private Long id;

    public static final String POLL_OPTION_PROPERTY = "pollOption";
    private Set<PollOptionDTO> pollOption;

    public static final String VOTE_INFO_PROPERTY = "voteInfo";
    public PollVoteInfoDTO voteInfo;

    public static final String DESIGN_PROPERTY = "design";
    public PollDesignEnum design;

    @JsonProperty(ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public Long getId() {
        return id;
    }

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

    @JsonProperty(ID_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setId(Long id) {
        this.id = id;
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

    @JsonProperty(DESIGN_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public PollDesignEnum getDesign() {
        return design;
    }

    @JsonProperty(DESIGN_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setDesign(PollDesignEnum design) {
        this.design = design;
    }
}
