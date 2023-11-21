
import '../../core/network/dto/create_post/create_post_request.dart';
import '../../features/create_post/domain/entity/create_post_entity.dart';

extension CreatePostEntityToRequest on CreatePostEntity {
  CreatePostRequest toRequest() {
    return CreatePostRequest(
      discussionTitle: discussionTitle,
      discussionText: discussionText,
      pollTitle: pollTitle,
      pollOptions: pollOptions.map((option) => option.toRequest()).toList(),
      tags: tags.map((tag) => tag.toRequest()).toList(),
    );
  }
}

extension on PollOptions {
  PollOptionsRequest toRequest() {
    return PollOptionsRequest(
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