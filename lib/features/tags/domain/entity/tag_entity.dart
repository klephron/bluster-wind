class TagEntity {

  final String title;

  TagEntity({
    required this.title,
  });

  factory TagEntity.fromJson(Map<String, dynamic> json) => TagEntity(
    title: json['title'],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
  };
}