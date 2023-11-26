package com.bluster.report.service.api;


import com.bluster.report.model.CommentReportData;
import com.bluster.report.model.DiscussionReportData;

public interface ReportService {
    DiscussionReportData reportDiscussion(DiscussionReportData report, Long discussionId, Long userId);

    CommentReportData reportComment(CommentReportData report, Long commentId, Long userId);
}
