import 'dart:developer';

import 'package:bluster_mobile/core/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/data/repository/feed_repository_impl.dart';
import 'package:bluster_mobile/domain/interactors/feed_interactor_impl.dart';
import 'package:bluster_mobile/features/feed/presentation/model/feed_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/material.dart';

class FeedViewModel extends ChangeNotifier {
  FeedViewModel({required this.feedType});

  final FeedModel feedModel = FeedModel(content: []);

  String feedType;
  int page = 0;
  int countOnPage = 8;

  Future<void> refresh() async {
    feedModel.content.clear();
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
        : feedRepositoryImpl.getSubsFeed(page, countOnPage);
    final response = await fun;
    response.when(left: (left) {
      log("$left");
    }, right: (right) {
      final res = right as FeedResponse;
      feedModel.updateFeed(res);
    });
    notifyListeners();
  }
}
