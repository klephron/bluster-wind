import 'dart:developer';

import 'package:bluster_mobile/domain/interactors/discussion_interactor_impl.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/discussion_entity.dart';
import 'package:flutter/material.dart';

class DiscussionViewModel extends ChangeNotifier {
  final DiscussionEntity discussionEntity = DiscussionEntity();

  int discussionId = -1;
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
      // TODO test remove later
      discussionEntity.updateDiscussionEntity(DiscussionEntity(
          discussionId: 1,
          title: "Title",
          text: "Text",
          createdBy: "name",
          createdDate: "20.23.23",
          discussionDesign: "BLACK",
          isPollInside: true,
          tags: [Tags(title: "TAG"), Tags(title: "TAG2"), Tags(title: "TAG3"), ],
          countLikes: 123,
          countOfComments: 323,
          comments: [
            Comments(
                id: 123,
                text: "Comment text",
                parentCommentId: null,
                userId: 1,
                createdBy: "Name comment",
                countLikes: 32,
                countDislikes: 12,
                createdDate: "2.22.22"),
            Comments(
                id: 123,
                text: "Comment text",
                parentCommentId: null,
                userId: 1,
                createdBy: "Name comment",
                countLikes: 32,
                countDislikes: 12,
                createdDate: "2.22.22")
          ],
          watchCount: 1321,
          poll: Poll(id: 12, pollPages: [
            PollPages(pollOptions: [
              PollOptions(id: 1, title: "Option 1"),
              PollOptions(id: 2, title: "Option 2"),
            ])
          ],
          voteInfo: VoteInfo(
            pollExpired: true
          ),
            dateExpired: "12.12.12",
            summary: Summary(
              text: "Sumary"
            )
          )));
      if(discussionEntity.poll?.voteInfo == null || discussionEntity.poll?.voteInfo?.pollExpired == true){
        isPollEnded = true;
      }
      notifyListeners();
    }, right: (right) {
      final result = right as DiscussionEntity;
      discussionEntity.updateDiscussionEntity(result);
      notifyListeners();
    });
  }

  Future<void> voteInPoll() async {
    final response =
        await discussionInteractorImpl.getDiscussionById(discussionId);
    response.when(
        left: (left) {
          log("Error while getting discussion.");
        },
        right: (right) {});
  }
}
