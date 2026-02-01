package com.bluster.report.model;

import com.bluster.discussion.model.CommentData;
import com.bluster.report.model.enums.ReportCommentCauseEnum;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Table(name = "comment_report")
public class CommentReportData extends ReportData {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "comment_id")
    private CommentData comment;

    @Enumerated(EnumType.STRING)
    @Column(name = "cause")
    private ReportCommentCauseEnum reportCause;
}
