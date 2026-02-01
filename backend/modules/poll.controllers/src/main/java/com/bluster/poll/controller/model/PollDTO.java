package com.bluster.poll.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import lombok.*;

import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;

import static com.bluster.poll.controller.model.PollDTO.*;

@ToString
@EqualsAndHashCode
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("Poll")
@JsonPropertyOrder({
    ID_PROPERTY, VOTING_PAGE_PROPERTY, VOTE_INFO_PROPERTY, DATE_EXPIRED_PROPERTY, SUMMARY_PROPERTY
})
public class PollDTO {

    public static final String ID_PROPERTY = "id";
    private Long id;

    public static final String VOTING_PAGE_PROPERTY = "pollPages";
    private List<PollPageDTO> pollPages = new ArrayList<>();

    public static final String VOTE_INFO_PROPERTY = "voteInfo";
    private PollVoteInfoDTO voteInfo;

    public static final String DATE_EXPIRED_PROPERTY = "dateExpired";
    private OffsetDateTime dateExpired;

    public static final String SUMMARY_PROPERTY = "summary";
    private SummaryDTO summary;

    @JsonProperty(SUMMARY_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public SummaryDTO getSummary() {
        return summary;
    }

    @JsonProperty(SUMMARY_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setSummary(SummaryDTO summary) {
        this.summary = summary;
    }

    @JsonProperty(DATE_EXPIRED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public OffsetDateTime getDateExpired() {
        return dateExpired;
    }

    @JsonProperty(DATE_EXPIRED_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setDateExpired(OffsetDateTime dateExpired) {
        this.dateExpired = dateExpired;
    }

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

    @JsonProperty(VOTING_PAGE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public List<PollPageDTO> getPollPages() {
        return pollPages;
    }

    @JsonProperty(VOTING_PAGE_PROPERTY)
    @JsonInclude(value = JsonInclude.Include.ALWAYS)
    public void setPollPages(List<PollPageDTO> votingPages) {
        this.pollPages = votingPages;
    }
}
