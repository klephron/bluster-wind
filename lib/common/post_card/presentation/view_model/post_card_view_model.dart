import 'dart:developer';

import 'package:bluster_mobile/common/post_card/domain/entity/report_discussion_entity.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/reaction_enum.dart';
import 'package:bluster_mobile/domain/interactors/post_card_interactor_impl.dart';
import 'package:bluster_mobile/network/dto/reaction/reaction_response.dart';
import 'package:flutter/material.dart';

class PostCardViewModel extends ChangeNotifier {
  int likesCount = 0;
  bool isErrorFollow = false;

  Future<void> followUser(int followId) async {
    final response = await postCardInteractorImpl.followUser(followId);
    response.when(left: (left) {
      log("Error while following user.");
      isErrorFollow = true;
      notifyListeners();
      debugPrint(left.toString());
    }, right: (right) {
      debugPrint("Successfully followed");
      isErrorFollow = false;
      notifyListeners();
    });
  }

  Future<void> unfollowUser(int unfollowId) async {
    final response = await postCardInteractorImpl.unfollowUser(unfollowId);
    response.when(left: (left) {
      log("Error while unfollowing user.");
      debugPrint(left.toString());
    }, right: (right) {
      debugPrint("Successfully unfollowed");
    });
  }

  Future<void> reactDiscussion(int discussionId, ReactionEnum reaction) async {
    final response = await postCardInteractorImpl.reactDiscussion(
        discussionId, reaction.name);
    response.when(left: (left) {
      debugPrint(left.toString());
    }, right: (right) {
      likesCount = (right as ReactionResponse).upvotes ?? 0;
      notifyListeners();
      debugPrint("Successfully reacted");
    });
  }

  Future<void> reportDiscussion(
      int discussionId, ReportDiscussionEntity entity) async {
    final response =
        await postCardInteractorImpl.reportDiscussion(discussionId, entity);
    response.when(left: (left) {
      debugPrint(left.toString());
    }, right: (right) {
      debugPrint("Successfully reported");
    });
  }
}
