import 'package:bluster_mobile/core/network/dto/comments_list/comments_list_response.dart';
import 'package:bluster_mobile/domain/interactors/comments_list_interactor_impl.dart';
import 'package:flutter/foundation.dart';

class CommentsListViewModel extends ChangeNotifier {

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
}
