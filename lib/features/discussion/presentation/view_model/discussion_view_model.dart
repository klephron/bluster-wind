import 'dart:developer';

import 'package:bluster_mobile/common/post_card/presentation/ui/reaction_enum.dart';
import 'package:bluster_mobile/domain/interactors/discussion_interactor_impl.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/discussion_entity.dart';
import 'package:flutter/material.dart';

class DiscussionViewModel extends ChangeNotifier {
  final DiscussionEntity discussionEntity = DiscussionEntity();

  bool isPollEnded = false;
  int selectedPollOption = -1;

  Future<void> refresh(int discussionId) async {
    await getDiscussionById(discussionId);
  }

  Future<void> getDiscussionById(int discussionId) async {
    final response =
        await discussionInteractorImpl.getDiscussionById(discussionId);
    response.when(left: (left) {
      log("Error while getting discussion.");
    }, right: (right) {
      final result = right as DiscussionEntity;
      discussionEntity.updateDiscussionEntity(result);
      if(discussionEntity.poll?.voteInfo == null || discussionEntity.poll?.voteInfo?.pollExpired == true){
        isPollEnded = true;
      }
      notifyListeners();
    });
  }

  Future<void> voteInPoll() async {
    final response =
        await discussionInteractorImpl.voteInPoll(discussionEntity.poll?.id ?? -1, selectedPollOption);
    response.when(
        left: (left) {
          log("Error while voting in poll.");
        },
        right: (right) {
          log("Successfully voted.");
        });
  }

  Future<void> reactDiscussion(int discussionId, ReactionEnum reaction) async {
    final response = await discussionInteractorImpl.reactDiscussion(
        discussionId, reaction);
    response.when(left: (left) {
      debugPrint(left.toString());
    }, right: (right) {
      debugPrint("Successfully reacted");
    });
  }
}
