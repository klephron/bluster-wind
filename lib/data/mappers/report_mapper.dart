
import 'package:bluster_mobile/domain/entity/report/report_comment_entity.dart';
import 'package:bluster_mobile/common/post_card/domain/entity/report_discussion_entity.dart';
import 'package:bluster_mobile/network/dto/report/report_comment_request.dart';
import 'package:bluster_mobile/network/dto/report/report_discussion_request.dart';

extension ReportDiscussionEntityToRequest on ReportDiscussionEntity {
  ReportDiscussionRequest toRequest() {
    return ReportDiscussionRequest(
      userId: userId,
      reportCause: reportCause,
      discussionId: discussionId,
      description: description,
      date: date
    );
  }
}

extension ReportCommentEntityToRequest on ReportCommentEntity {
  ReportCommentRequest toRequest() {
    return ReportCommentRequest(
        userId: userId,
        reportCause: reportCause,
        commentId: commentId,
        description: description,
        date: date
    );
  }
}