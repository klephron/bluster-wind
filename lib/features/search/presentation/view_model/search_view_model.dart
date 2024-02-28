import 'dart:async';
import 'dart:developer';

import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/domain/interactors/search_interactor_impl.dart';
import 'package:bluster_mobile/features/search/domain/entity/search_entity.dart';
import 'package:bluster_mobile/features/search/presentation/model/search_model.dart';
import 'package:bluster_mobile/network/dto/search/search_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:chopper/chopper.dart';
import 'package:flutter/material.dart';

class SearchViewModel extends ChangeNotifier {
  String currentSearch = "";
  String mode = "all";
  int page = 0;
  int countOnPage = 10;
  SearchModel searchModel = SearchModel(content: []);
  Timer? _searchTimer;
  final searchEntity = SearchEntity(content: []);
  List<PostCardModel> postsCardModel = [];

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
    _searchTimer = Timer(Duration.zero, () {});
    styles = {
      "all": chosen,
      "nick": notChosen,
      "post": notChosen,
      "tags": notChosen,
    };
  }

  void onChangeMode(String newMode) {
    page = 0;
    searchModel.content = [];
    mode = newMode;
    styles.forEach((key, value) {
      if (key != newMode) {
        styles[key] = notChosen;
      } else {
        styles[key] = chosen;
      }
    });
    onSearchChanged();
    notifyListeners();
  }

  Future<void> onSearchChanged() async {
    searchModel.content = [];
    page = 0;
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 700), () {
      getSearchResult();
    });
    notifyListeners();
  }

  Future<Either<DataError, SearchResponse>> getSearchFun() {
    switch (mode) {
      case ("all"):
        //todo поменять на general поиск
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      case ("nick"):
        //todo поменять на поиск по автору
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      case ("post"):
        //todo поменять на поиск по посту
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      case ("tags"):
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      default:
        //todo поменять на general поиск
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
    }
  }

  Future<void> getSearchResult() async {
    if (currentSearch.isEmpty) return;
    final fun = getSearchFun();
    final response = await fun;
    response.when(left: (left) {
      log(left.toString());
    }, right: (right) {
      log(right.toString());
      final res = right as SearchResponse;
      searchModel.updateSearch(res);
      notifyListeners();
    });
  }
}
