package com.bluster.report.controller.model;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import com.bluster.report.model.enums.ReportDiscussionCauseEnum;
import lombok.*;

import static com.bluster.report.controller.model.DiscussionReportDTO.*;


@ToString
@EqualsAndHashCode(callSuper = true)
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("DiscussionReport")
@JsonPropertyOrder({
    USER_ID_PROPERTY, REPORT_CAUSE_PROPERTY, DISCUSSION_ID_PROPERTY,
    DESCRIPTION_PROPERTY, DATE_PROPERTY, IS_CONSIDERED_PROPERTY
})
public class DiscussionReportDTO extends ReportDTO{

    public static final String REPORT_CAUSE_PROPERTY = "reportCause";
    private ReportDiscussionCauseEnum reportCause;

    public static final String DISCUSSION_ID_PROPERTY = "discussionId";
    private Long discussionId;

    @JsonProperty(REPORT_CAUSE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "SPAM")
    public ReportDiscussionCauseEnum getReportCause() {
        return reportCause;
    }

    @JsonProperty(REPORT_CAUSE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setReportCause(ReportDiscussionCauseEnum reportCause) {
        this.reportCause = reportCause;
    }

    @JsonProperty(DISCUSSION_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "7")
    public Long getDiscussionId() {
        return discussionId;
    }

    @JsonProperty(DISCUSSION_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setDiscussionId(Long discussionId) {
        this.discussionId = discussionId;
    }
}
