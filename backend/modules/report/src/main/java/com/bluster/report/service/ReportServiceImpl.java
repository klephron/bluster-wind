package com.bluster.report.service;

import com.bluster.discussion.exception.CommentNotFoundException;
import com.bluster.discussion.exception.DiscussionNotFoundException;
import com.bluster.discussion.model.CommentData;
import com.bluster.discussion.model.DiscussionData;
import com.bluster.discussion.repository.CommentRepository;
import com.bluster.discussion.repository.DiscussionRepository;
import com.bluster.report.model.CommentReportData;
import com.bluster.report.model.DiscussionReportData;
import com.bluster.report.repository.ReportRepository;
import com.bluster.report.service.api.ReportService;
import com.bluster.user.exception.UserNotFoundException;
import com.bluster.user.model.UserData;
import com.bluster.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class ReportServiceImpl implements ReportService {

    private final ReportRepository reportRepository;
    private final UserRepository userRepository;
    private final DiscussionRepository discussionRepository;
    private final CommentRepository commentRepository;

    @Override
    public DiscussionReportData reportDiscussion(DiscussionReportData report, Long discussionId, Long userId) {

        UserData user = userRepository.findById(userId).orElseThrow(() -> new UserNotFoundException(userId));
        DiscussionData discussion = discussionRepository.findById(discussionId)
            .orElseThrow(() -> new DiscussionNotFoundException(discussionId));

        report.setUser(user);
        report.setDiscussion(discussion);

        reportRepository.save(report);

        return report;
    }

    @Override
    public CommentReportData reportComment(CommentReportData report, Long commentId, Long userId) {
        UserData user = userRepository.findById(userId).orElseThrow(() -> new UserNotFoundException(userId));
        CommentData comment = commentRepository.findById(commentId)
            .orElseThrow(() -> new CommentNotFoundException(commentId));

        report.setUser(user);
        report.setComment(comment);

        reportRepository.save(report);

        return report;
    }
}
