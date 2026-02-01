class TagResponse {
  final String title;

  TagResponse({
    required this.title,
  });

  factory TagResponse.fromJson(Map<String, dynamic> json) => TagResponse(
        title: json['title'],
      );
}
