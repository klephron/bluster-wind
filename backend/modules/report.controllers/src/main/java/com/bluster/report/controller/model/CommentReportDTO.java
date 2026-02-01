package com.bluster.report.controller.model;

import com.bluster.report.model.enums.ReportCommentCauseEnum;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonPropertyOrder;
import com.fasterxml.jackson.annotation.JsonTypeName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.*;

import static com.bluster.report.controller.model.CommentReportDTO.*;

@ToString
@EqualsAndHashCode(callSuper = true)
@Builder
@AllArgsConstructor
@NoArgsConstructor
@JsonTypeName("CommentReport")
@JsonPropertyOrder({
    USER_ID_PROPERTY, REPORT_CAUSE_PROPERTY, COMMENT_ID_PROPERTY,
    DESCRIPTION_PROPERTY, DATE_PROPERTY, IS_CONSIDERED_PROPERTY
})
public class CommentReportDTO extends ReportDTO{

    public static final String REPORT_CAUSE_PROPERTY = "reportCause";
    private ReportCommentCauseEnum reportCause;

    public static final String COMMENT_ID_PROPERTY = "commentId";
    private Long commentId;

    @JsonProperty(REPORT_CAUSE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "SPAM")
    public ReportCommentCauseEnum getReportCause() {
        return reportCause;
    }

    @JsonProperty(REPORT_CAUSE_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setReportCause(ReportCommentCauseEnum reportCause) {
        this.reportCause = reportCause;
    }

    @JsonProperty(COMMENT_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    @Schema(example = "51")
    public Long getCommentId() {
        return commentId;
    }

    @JsonProperty(COMMENT_ID_PROPERTY)
    @JsonInclude(JsonInclude.Include.ALWAYS)
    public void setCommentId(Long commentId) {
        this.commentId = commentId;
    }
}
