
class ReactionResponse {
  int? upvotes;
  int? downvotes;

  ReactionResponse({this.upvotes, this.downvotes});

  ReactionResponse.fromJson(Map<String, dynamic> json) {
    upvotes = json['upvotes'];
    downvotes = json['downvotes'];
  }
}