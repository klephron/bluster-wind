class TagRequest {
  final String title;

  TagRequest({
    required this.title,
  });

  Map<String, dynamic> toJson() => {
        "title": title,
      };
}
