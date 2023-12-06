
class CreatePostEntity {
  final String discussionTitle;
  final String discussionText;
  final String pollTitle;
  final List<PollOptions> pollOptions;
  final String pollDesign;
  final List<PollTags> tags;
  final String expirationPollDate;

  CreatePostEntity({
    required this.discussionTitle,
    required this.discussionText,
    required this.pollTitle,
    required this.pollOptions,
    required this.pollDesign,
    required this.tags,
    required this.expirationPollDate
  });

  Map<String, dynamic> toJson() => {
    "discussionTitle": discussionTitle,
    "discussionText": discussionText,
    "pollTitle": pollTitle,
    "pollOptions": List<dynamic>.from(pollOptions.map((x) => x.toJson())),
    "pollDesign": pollDesign,
    "tags": List<dynamic>.from(tags.map((x) => x.toJson())),
    "expirationPollDate": expirationPollDate,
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
  int id;
  String title;

  PollOptions({
    required this.id,
    required this.title,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
  };
}