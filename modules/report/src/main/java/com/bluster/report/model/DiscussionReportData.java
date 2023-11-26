package com.bluster.report.model;


import com.bluster.discussion.model.DiscussionData;
import com.bluster.report.model.enums.ReportDiscussionCauseEnum;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
@Builder
@AllArgsConstructor
@Table(name = "discussion_report")
public class DiscussionReportData extends ReportData{

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "discussion_id")
    private DiscussionData discussion;

    @Enumerated(EnumType.STRING)
    @Column(name = "cause")
    private ReportDiscussionCauseEnum reportCause;

    public DiscussionReportData() {
        super();
    }
}
