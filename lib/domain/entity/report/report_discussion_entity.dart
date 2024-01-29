class ReportDiscussionEntity {
  final int? userId;
  final String? reportCause;
  final int? discussionId;
  final String? description;
  final double? date;

  ReportDiscussionEntity(
      {required this.userId,
      required this.reportCause,
      required this.discussionId,
      required this.description,
      required this.date});
}
