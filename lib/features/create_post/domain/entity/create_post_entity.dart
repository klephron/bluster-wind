
class CreatePostEntity {
  final String discussionTitle;
  final String discussionText;
  final String pollTitle;
  final List<PollOptions> pollOptions;
  final List<PollTags> tags;

  CreatePostEntity({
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

class PollTags {
  final String title;

  const PollTags({
    required this.title
  });

  Map<String, dynamic> toJson() => {
    "title": title,
  };

}

class PollOptions {
  String title;

  PollOptions({
    required this.title,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
  };
}