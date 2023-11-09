import 'dart:convert';
CreatePostEntity createPostEntityFromJson(String str) => CreatePostEntity.fromJson(json.decode(str));

String createPostEntityToJson(CreatePostEntity data) => json.encode(data.toJson());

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

  factory CreatePostEntity.fromJson(Map<String, dynamic> json) => CreatePostEntity(
    discussionTitle: json["discussionTitle"],
    discussionText: json["discussionText"],
    pollTitle: json["pollTitle"],
    pollOptions: List<PollOptions>.from(json["pollOptions"].map((x) => PollOptions.fromJson(x))),
    tags: List<PollTags>.from(json["tags"].map((x) => PollTags.fromJson(x))),
  );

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

  factory PollTags.fromJson(Map<String, dynamic> json) => PollTags(
    title: json["title"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
  };

}

class PollOptions {
  String title;

  PollOptions({
    required this.title,
  });

  factory PollOptions.fromJson(Map<String, dynamic> json) => PollOptions(
    title: json["title"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
  };
}