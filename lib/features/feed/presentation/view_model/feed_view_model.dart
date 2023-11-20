import 'dart:developer';

import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/material.dart';

class FeedViewModel extends ChangeNotifier {
  String _feedType = "home";
  Color homeColor = AppColors.red;
  Color subsColor = AppColors.grey;

  set feedType(value) {
    _feedType = value;
  }

  String get feedType => _feedType;
}