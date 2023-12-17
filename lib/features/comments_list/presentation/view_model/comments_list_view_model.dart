import 'package:bluster_mobile/core/network/dto/comments_list/comments_list_response.dart';
import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';
import 'package:bluster_mobile/domain/interactors/comments_list_interactor_impl.dart';
import 'package:bluster_mobile/features/comments_list/domain/entity/comment_entity.dart';
import 'package:bluster_mobile/features/comments_list/presentation/models/comments_list_model.dart';
import 'package:flutter/foundation.dart';

class CommentsListViewModel extends ChangeNotifier {

  int page = 0;
  int countOnPage = 10;
  String commentField = "";
  int? commentIdToReply;

  final commentsModel = CommentsListModel(content: []);
  List<CommentCardModel> commentsCardModel = [];

  Future<void> refresh(int discussionId) async {
    debugPrint("refresh");
    commentsModel.content.clear();
    page = 0;
    getComments(discussionId);
    page++;
  }

  Future<void> getComments(int discussionId) async {
    debugPrint("getComments");
    final response = await commentsListInteractorImpl.getComments(discussionId, page, countOnPage);
    response.when(left: (left) {
      debugPrint("Error while getting comments.");
    }, right: (right) {
      final response = right as CommentsResponse;
      commentsModel.updateCommentsList(response);
      commentsCardModel = commentsModel.convertToCommentList();
    });
    notifyListeners();
  }

  Future<void> comment(CommentEntityRequest entity, int discussionId)  async {
    final response = await commentsListInteractorImpl.comment(entity, discussionId);
    response.when(left: (left) {
      debugPrint("Error while writing comment.");
    }, right: (right) {
      final res = right;
      debugPrint("result = $res");
    });
    notifyListeners();
  }
}
