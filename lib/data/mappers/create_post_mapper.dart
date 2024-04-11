
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/network/dto/create_post/create_post_request.dart';

extension CreatePostEntityToRequest on CreatePostEntity {
  CreatePostRequest toRequest() {
    return CreatePostRequest(
      discussionTitle: discussionTitle,
      discussionText: discussionText,
      pollOptions: pollOptions.map((option) => option.toRequest()).toList(),
      discussionDesign: discussionDesign,
      tags: tags?.map((tag) => tag.toRequest()).toList(),
      expirationPollDate: expirationPollDate
    );
  }
}

extension on PollOptions {
  PollOptionsRequest toRequest() {
    return PollOptionsRequest(
      //id: id,
      title: title
    );
  }
}

extension on PollTags {
  PollTagsRequest toRequest() {
    return PollTagsRequest(
        title: title
    );
  }
}