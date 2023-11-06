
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
}

class PollTags {
  final String title;

  const PollTags({
    required this.title
  });

}

class PollOptions {
  final String title;

  const PollOptions({
    required this.title,
  });
}