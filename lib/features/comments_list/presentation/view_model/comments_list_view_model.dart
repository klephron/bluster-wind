import 'package:bluster_mobile/core/network/dto/comments_list/comments_list_response.dart';
import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';
import 'package:bluster_mobile/domain/interactors/comments_list_interactor_impl.dart';
import 'package:bluster_mobile/features/comments_list/domain/entity/comment_entity.dart';
import 'package:flutter/foundation.dart';

class CommentsListViewModel extends ChangeNotifier {
  final List commentsList = [
    CommentCardModel(
          image: "",
          name: "Имя",
          createdDate: "1 день",
          text:
          "dfkljafk fkalsk fjfk lasjkl fjlksa kjfjlsa flkasl fjlkasjk fkalsjkl fjajskl fjlksaj fklsajk fjlajs"
    ),
    CommentCardModel(
        image: "",
        name: "Имя",
        createdDate: "1 день",
        text:
        "dfkljafk fkalsk fjfk lasjkl fjlksa kjfjlsa flkasl fjlkasjk fkalsjkl fjajskl fjlksaj fklsajk fjlajs"
    ),
    CommentCardModel(
        image: "",
        name: "Имя",
        createdDate: "1 день",
        text:
        "dfkljafk fkalsk fjfk lasjkl fjlksa kjfjlsa flkasl fjlkasjk fkalsjkl fjajskl fjlksaj fklsajk fjlajs"
    ),
    CommentCardModel(
        image: "",
        name: "Имя",
        createdDate: "1 день",
        text:
        "dfkljafk fkalsk fjfk lasjkl fjlksa kjfjlsa flkasl fjlkasjk fkalsjkl fjajskl fjlksaj fklsajk fjlajs"
    ),
  ];


  Future<void> getComments(int discussionId) async {
    final response = await commentsListInteractorImpl.getComments(discussionId);
    response.when(left: (left) {
      debugPrint("Error while getting comments.");
    }, right: (right) {
      final res = right as CommentsResponse;
      debugPrint("result = ${res}");
    });
    notifyListeners();
  }

  Future<void> comment(CommentEntity entity, int discussionId)  async {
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
