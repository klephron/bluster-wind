import 'dart:developer';

import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/features/feed/domain/entity/feed_entity.dart';
import 'package:bluster_mobile/domain/interactors/feed_interactor_impl.dart';
import 'package:flutter/material.dart';

class FeedViewModel extends ChangeNotifier {
  FeedViewModel({required this.feedType});
  final feedEntity = FeedEntity(content: []);
  List<PostCardModel> postsCardModel = [];

  String feedType;
  int page = 0;
  int countOnPage = 8;


  Future<void> refresh() async {
    feedEntity.content.clear();
    page = 0;
    getFeed();
    page++;
  }

  Future<void> getFeed() async {
    if (feedType != "home" && feedType != "subs_feed") {
      return;
    }
    final fun = feedType == "home"
        ? feedInteractorImpl.getHomeFeed(page, countOnPage)
        : feedInteractorImpl.getSubsFeed(page, countOnPage);
    final response = await fun;
    response.when(left: (left) {
      log("$left");
    }, right: (right) {
      final res = right as FeedEntity;
      feedEntity.updateDiscussionList(res);
      postsCardModel = feedEntity.convertToPostCardList();
    });
    notifyListeners();
  }
}