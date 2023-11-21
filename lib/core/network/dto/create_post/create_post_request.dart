
class CreatePostRequest {
  final String discussionTitle;
  final String discussionText;
  final String pollTitle;
  final List<PollOptionsRequest> pollOptions;
  final List<PollTagsRequest> tags;

  CreatePostRequest({
    required this.discussionTitle,
    required this.discussionText,
    required this.pollTitle,
    required this.pollOptions,
    required this.tags
  });

  Map<String, dynamic> toJson() => {
    "discussionTitle": discussionTitle,
    "discussionText": discussionText,
    "pollTitle": pollTitle,
    "pollOptions": List<dynamic>.from(pollOptions.map((x) => x.toJson())),
    "tags": List<dynamic>.from(tags.map((x) => x.toJson())),
  };
}

class PollTagsRequest {
  final String title;

  const PollTagsRequest({
    required this.title
  });


  Map<String, dynamic> toJson() => {
    "title": title,
  };

}

class PollOptionsRequest {
  String title;

  PollOptionsRequest({
    required this.title,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
  };
}