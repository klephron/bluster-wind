
import 'dart:developer';

import 'package:bluster_mobile/domain/interactors/discussion_interactor_impl.dart';
import 'package:flutter/material.dart';

class DiscussionViewModel extends ChangeNotifier{


  Future<void> getDiscussionById(int discussionId) async {
    final response = await discussionInteractorImpl.getDiscussionById(discussionId);
    response.when(left: (left) {
      log("Error while getting discussion.");
    }, right: (right) {

    });
  }

  Future<void> voteInPoll(int discussionId) async {
    final response = await discussionInteractorImpl.getDiscussionById(discussionId);
    response.when(left: (left) {
      log("Error while getting discussion.");
    }, right: (right) {

    });
  }

}