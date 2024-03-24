import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/discussion_entity.dart';
import 'package:bluster_mobile/network/dto/discussion/discussion_response.dart';

extension DiscussionResponseToEntity on DiscussionResponse {
  DiscussionEntity toEntity() {
    return DiscussionEntity(
        discussionId: discussionId,
        title: title,
        text: text,
        createdBy: createdBy,
        userId: userId,
        createdDate: DateConverter.timestampToDateString(createdDate),
        discussionDesign: discussionDesign,
        isPollInside: isPollInside,
        tags: tags?.map((tag) => tag.toEntity()).toList(),
        countLikes: countLikes,
        countOfComments: countOfComments,
        comments: comments?.map((comment) => comment.toEntity()).toList(),
        watchCount: watchCount,
        poll: poll?.toEntity());
  }
}

extension TagsResponseToEntity on TagsResponse {
  Tag toEntity() {
    return Tag(title: title);
  }
}

extension CommentsResponseToEntity on CommentsResponse {
  Comment toEntity() {
    return Comment(
      id: id,
      text: text,
      parentCommentId: parentCommentId,
      userId: userId,
      createdBy: createdBy,
      countLikes: countLikes,
      countDislikes: countDislikes,
      createdDate: DateConverter.timestampToDateString(createdDate),
    );
  }
}

extension PollResponseToEntity on PollResponse {
  Poll toEntity() {
    return Poll(
        id: id,
        pollPages: pollPages?.map((page) => page.toEntity()).toList(),
        voteInfo: voteInfo?.toEntity(),
        dateExpired: DateConverter.timestampToDatetime(dateExpired),
        summary: summary?.toEntity());
  }
}

extension PollPagesResponseToEntity on PollPagesResponse {
  PollPages toEntity() {
    return PollPages(
      pollOptions: pollOptions?.map((option) => option.toEntity()).toList(),
    );
  }
}

extension PollOptionsResponseToEntity on PollOptionsResponse {
  PollOptions toEntity() {
    return PollOptions(id: id, title: title);
  }
}

extension VoteInfoResponseToEntity on VoteInfoResponse {
  VoteInfo toEntity() {
    return VoteInfo(
        voteOptions: voteOptions?.map((option) => option.toEntity()).toList(),
        pollExpired: pollExpired);
  }
}

extension SummaryResponseToEntity on SummaryResponse {
  Summary toEntity() {
    return Summary(text: text, createdDate: createdDate);
  }
}
