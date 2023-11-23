import 'dart:developer';

import 'package:bluster_mobile/core/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/data/repository/feed_repository_impl.dart';
import 'package:bluster_mobile/features/feed/presentation/model/feed_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/material.dart';

class FeedViewModel extends ChangeNotifier {
  final FeedModel feedModel = FeedModel();

  String feedType = "home";
  final int _page = 0;
  final int _countOnPage = 5;

  Future<void> getFeed() async {
    final fun = feedType == "home" ? feedRepositoryImpl.getHomeFeed(_page, _countOnPage) : feedRepositoryImpl.getSubsFeed(_page, _countOnPage);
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
