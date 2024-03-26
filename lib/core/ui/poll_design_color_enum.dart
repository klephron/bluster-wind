
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/material.dart';

enum DiscussionDesignColorEnum { BLACK, GREEN, YELLOW, PINK, BLUE, RED }

DiscussionDesignColorEnum getEnumColorFromString(String color) {
  switch (color) {
    case 'BLACK':
      return DiscussionDesignColorEnum.BLACK;
    case 'GREEN':
      return DiscussionDesignColorEnum.GREEN;
    case 'YELLOW':
      return DiscussionDesignColorEnum.YELLOW;
    case 'PINK':
      return DiscussionDesignColorEnum.PINK;
    case 'BLUE':
      return DiscussionDesignColorEnum.BLUE;
    case 'RED':
      return DiscussionDesignColorEnum.RED;
    default:
      return DiscussionDesignColorEnum.BLACK;
  }
}

extension DiscussionDesignColorExtension on DiscussionDesignColorEnum {
  Color get color {
    switch (this) {
      case DiscussionDesignColorEnum.BLACK:
        return AppColors.black;
      case DiscussionDesignColorEnum.GREEN:
        return AppColors.moodGreen;
      case DiscussionDesignColorEnum.YELLOW:
        return AppColors.moodYellow;
      case DiscussionDesignColorEnum.PINK:
        return AppColors.moodPink;
      case DiscussionDesignColorEnum.BLUE:
        return AppColors.moodBlue;
      case DiscussionDesignColorEnum.RED:
        return AppColors.moodRed;
    }
  }
}