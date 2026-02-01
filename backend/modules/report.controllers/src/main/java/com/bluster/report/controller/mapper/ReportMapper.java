package com.bluster.report.controller.mapper;

import com.bluster.report.controller.model.CommentReportDTO;
import com.bluster.report.controller.model.DiscussionReportDTO;
import com.bluster.report.controller.model.ReportDTO;
import com.bluster.report.model.CommentReportData;
import com.bluster.report.model.DiscussionReportData;
import com.bluster.report.model.ReportData;
import org.springframework.stereotype.Component;

import java.time.OffsetDateTime;

@Component
public class ReportMapper {

    private <DTO extends ReportDTO, DATA extends ReportData> void mapToData(DATA data, DTO dto) {
        data.setDescription(dto.getDescription());
        data.setDate(OffsetDateTime.now());
        data.setConsidered(false);
    }

    private <DTO extends ReportDTO, DATA extends ReportData> void mapFromData(DTO dto, DATA data) {
        dto.setUserId(data.getUser().getId());
        dto.setDescription(data.getDescription());
        dto.setDate(data.getDate());
        dto.setConsidered(data.isConsidered());
    }

    public DiscussionReportData mapToDiscussionReportData(DiscussionReportDTO discussionReportDTO) {
        DiscussionReportData discussionReportData = new DiscussionReportData();

        mapToData(discussionReportData, discussionReportDTO);

        discussionReportData.setReportCause(discussionReportDTO.getReportCause());

        return discussionReportData;
    }

    public DiscussionReportDTO mapFromDiscussionReportData(DiscussionReportData discussionReportData) {
        DiscussionReportDTO discussionReportDTO = new DiscussionReportDTO();

        mapFromData(discussionReportDTO, discussionReportData);

        discussionReportDTO.setDiscussionId(discussionReportData.getDiscussion().getId());
        discussionReportDTO.setReportCause(discussionReportData.getReportCause());

        return discussionReportDTO;
    }

    public CommentReportData mapToCommentReportData(CommentReportDTO commentReportDTO) {
        CommentReportData commentReportData = new CommentReportData();

        mapToData(commentReportData, commentReportDTO);

        commentReportData.setReportCause(commentReportDTO.getReportCause());

        return commentReportData;
    }

    public CommentReportDTO mapFromCommentReportData(CommentReportData commentReportData) {
        CommentReportDTO commentReportDTO = new CommentReportDTO();

        mapFromData(commentReportDTO, commentReportData);

        commentReportDTO.setCommentId(commentReportData.getComment().getId());
        commentReportDTO.setReportCause(commentReportData.getReportCause());

        return commentReportDTO;
    }
}
