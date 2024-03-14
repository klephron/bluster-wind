
class CreatePostRequest {
  final String discussionTitle;
  final String discussionText;
  //final String pollTitle;
  final List<PollOptionsRequest> pollOptions;
  final String discussionDesign;
  final List<PollTagsRequest> tags;
  final String? expirationPollDate;

  CreatePostRequest({
    required this.discussionTitle,
    required this.discussionText,
    //required this.pollTitle,
    required this.pollOptions,
    required this.discussionDesign,
    required this.tags,
    required this.expirationPollDate
  });

  Map<String, dynamic> toJson() => {
    "discussionTitle": discussionTitle,
    "discussionText": discussionText,
    //"pollTitle": pollTitle,
    "pollOptions": List<dynamic>.from(pollOptions.map((x) => x.toJson())),
    "discussionDesign": discussionDesign,
    "tags": List<dynamic>.from(tags.map((x) => x.toJson())),
    "expirationPollDate": expirationPollDate,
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
  //int id;
  String title;

  PollOptionsRequest({
    //required this.id,
    required this.title,
  });

  Map<String, dynamic> toJson() => {
    //"id": id,
    "title": title,
  };
}