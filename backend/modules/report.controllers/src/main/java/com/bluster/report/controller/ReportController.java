package com.bluster.report.controller;

import com.bluster.report.controller.api.ReportApi;
import com.bluster.report.controller.mapper.ReportMapper;
import com.bluster.report.controller.model.CommentReportDTO;
import com.bluster.report.controller.model.DiscussionReportDTO;
import com.bluster.report.model.CommentReportData;
import com.bluster.report.model.DiscussionReportData;
import com.bluster.report.service.api.ReportService;
import com.bluster.user.controller.service.UserAuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@CrossOrigin
public class ReportController implements ReportApi {

    private final ReportService reportService;
    private final UserAuthService userAuthService;
    private final ReportMapper reportMapper;

    @Override
    public ResponseEntity<DiscussionReportDTO> reportDiscussion(Long discussionId, DiscussionReportDTO discussionReportDTO) {
        Long userId = userAuthService.getUserId();
        DiscussionReportData reportData = reportMapper.mapToDiscussionReportData(discussionReportDTO);

        return new ResponseEntity<>(
            reportMapper.mapFromDiscussionReportData(reportService.reportDiscussion(reportData, discussionId, userId)),
            HttpStatus.OK);
    }

    @Override
    public ResponseEntity<CommentReportDTO> reportComment(Long commentId, CommentReportDTO commentReportDTO) {
        Long userId = userAuthService.getUserId();
        CommentReportData reportData = reportMapper.mapToCommentReportData(commentReportDTO);


        return new ResponseEntity<>(
            reportMapper.mapFromCommentReportData(reportService.reportComment(reportData, commentId, userId)),
            HttpStatus.OK);
    }
}
