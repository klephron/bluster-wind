import 'package:bluster_mobile/features/feed/domain/entity/feed_entity.dart';
import 'package:bluster_mobile/network/dto/feed/feed_response.dart';

extension FeedResponseToEntity on FeedResponse {
  FeedEntity toEntity() {
    return FeedEntity(
      totalElements: totalElements,
      content: content!.map((option) => option.toEntity()).toList(),
    );
  }
}

extension ContentToEntity on ContentResponse {
  Content toEntity() {
    return Content(
        discussionId: discussionId,
        title: title,
        text: text,
        createdBy: createdBy,
        userId: userId,
        createdDate: createdDate,
        discussionDesign: discussionDesign,
        isPollInside: isPollInside,
        tags: tags?.map((option) => option.toEntity()).toList(),
        countLikes: countLikes,
        countOfComments: countOfComments,
        comments: comments?.map((option) => option.toEntity()).toList(),
        watchCount: watchCount);
  }
}

extension TagsToEntity on TagsResponse {
  Tags toEntity() {
    return Tags(title: title);
  }
}

extension CommentsToEntity on CommentsResponse {
  Comments toEntity() {
    return Comments(
        id: id,
        text: text,
        parentCommentId: parentCommentId,
        countLikes: countLikes,
        countDislikes: countDislikes,
        createdDate: createdDate
    );
  }
}