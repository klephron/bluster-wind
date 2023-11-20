import 'dart:developer';

import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/material.dart';

class FeedViewModel extends ChangeNotifier {
  String _feedType = "home";
  Color homeColor = AppColors.red;
  Color subsColor = AppColors.grey;

  void onChangeFeedType() {
    log(feedType);
    homeColor = (feedType == "home") ? AppColors.red : AppColors.grey;
    subsColor = (feedType == "subs_feed") ? AppColors.red : AppColors.grey;
    notifyListeners();
  }

  set feedType(value) {
    _feedType = value;
  }

  String get feedType => _feedType;
}