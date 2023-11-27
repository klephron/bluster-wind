
class CommentsResponse {
  List<Comments>? comments;

  CommentsResponse({this.comments});

  CommentsResponse.fromJson(Map<String, dynamic> json) {
    if (json['comments'] != null) {
      comments = <Comments>[];
      json['comments'].forEach((v) {
        comments!.add(Comments.fromJson(v));
      });
    }
  }
}

class Comments {
  int? id;
  String? text;
  int? parentCommentId;
  int? countLikes;
  int? countDislikes;

  Comments(
      {this.id,
        this.text,
        this.parentCommentId,
        this.countLikes,
        this.countDislikes});

  Comments.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
    parentCommentId = json['parentCommentId'];
    countLikes = json['countLikes'];
    countDislikes = json['countDislikes'];
  }
}