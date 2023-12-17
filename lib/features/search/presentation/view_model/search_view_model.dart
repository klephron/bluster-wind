import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:flutter/material.dart';

class SearchViewModel extends ChangeNotifier {
  String currentSearch = "";
  String mode = "all";

  TextStyle chosen = const TextStyle(
    fontFamily: 'Evolventa',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.red,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.red,
  );

  TextStyle notChosen = const TextStyle(
    fontFamily: 'Evolventa',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.grey,
  );

  late Map<String, TextStyle> styles;

  SearchViewModel() {
    styles = {
      "all": chosen,
      "nick": notChosen,
      "post": notChosen,
      "tags": notChosen,
    };
  }

  void onChangeMode(String newMode) {
    mode = newMode;
    styles.forEach((key, value) {
      if (key != newMode) {
        styles[key] = notChosen;
      } else {
        styles[key] = chosen;
      }
    });
    notifyListeners();
  }
}
