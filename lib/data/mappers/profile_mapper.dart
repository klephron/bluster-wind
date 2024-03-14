import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/network/dto/profile/discussions_list_response.dart';
import 'package:bluster_mobile/features/profile/domain/entity/discussion_list_entity.dart';
import 'package:bluster_mobile/network/dto/profile/edit_profile_request.dart';

extension DiscussionListToEntity on DiscussionsListResponse {
  DiscussionListEntity toEntity() {
    return DiscussionListEntity(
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

extension EditProfileEntityToRequest on EditProfileEntity {
  EditProfileRequest toRequest() {
    return EditProfileRequest(
      firstname: firstname,
      lastname: lastname,
      aboutMe: aboutMe,
      email: email,
      birthDate: DateConverter.dateTimeToStringWithTimezone(dateTime: birthDate),
      sex: sex?.name,
      location: location,
      accountType: accountPrivacy?.name
    );
  }
}