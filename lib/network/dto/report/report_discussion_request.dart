
class ReportDiscussionRequest {
  int? userId;
  String? reportCause;
  int? discussionId;
  String? description;
  double? date;

  ReportDiscussionRequest(
      {this.userId,
        this.reportCause,
        this.discussionId,
        this.description,
        this.date});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['reportCause'] = reportCause;
    data['discussionId'] = discussionId;
    data['description'] = description;
    data['date'] = date;
    return data;
  }
}