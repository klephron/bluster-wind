import 'dart:async';
import 'dart:developer';

import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/domain/interactors/search_interactor_impl.dart';
import 'package:bluster_mobile/features/feed/domain/entity/feed_entity.dart';
import 'package:bluster_mobile/domain/interactors/feed_interactor_impl.dart';
import 'package:bluster_mobile/features/feed/presentation/resources/feed_type_enum.dart';
import 'package:bluster_mobile/features/feed/presentation/resources/search_modes_enum.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:chopper/chopper.dart';
import 'package:flutter/material.dart';

class FeedViewModel extends ChangeNotifier {
  FeedViewModel({required this.feedType});
  final feedEntity = FeedEntity(content: []);
  List<PostCardModel> postsCardModel = [];

  //feed
  FeedTypeEnum feedType;
  int page = 0;
  int countOnPage = 8;

  //search
  bool isSearchOpened = false;
  String currentSearch = "";
  SearchModeEnum mode = SearchModeEnum.all;
  Timer? _searchTimer = Timer(Duration.zero, () {});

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

  late Map<SearchModeEnum, TextStyle> styles = {
    SearchModeEnum.all: chosen,
    SearchModeEnum.nick: notChosen,
    SearchModeEnum.post: notChosen,
    SearchModeEnum.tags: notChosen,
  };


  Future<void> refresh() async {
    feedEntity.content.clear();
    page = 0;
    getFeed();
    page++;
  }

  Future<void> getFeed() async {
    if (feedType != FeedTypeEnum.HOME && feedType != FeedTypeEnum.SUBS_FEED) {
      return;
    }
    final fun = feedType == FeedTypeEnum.HOME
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

  Future<void> onSearchChanged() async {
    page = 0;
    feedEntity.content.clear();
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 700), () {
      getSearchResult();
    });
    notifyListeners();
  }

  Future<Either<DataError, FeedEntity>> getSearchFun() {
    switch (mode) {
      case (SearchModeEnum.all):
      //todo поменять на general поиск
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      case (SearchModeEnum.nick):
      //todo поменять на поиск по автору
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      case (SearchModeEnum.post):
      //todo поменять на поиск по посту
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      case (SearchModeEnum.tags):
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
      default:
      //todo поменять на general поиск
        return searchInteractorImpl.getDiscussionsByTag(
            currentSearch.strip(), page, countOnPage);
    }
  }

  void onChangeMode(SearchModeEnum newMode) {
    page = 0;
    //searchModel.content = []; ?????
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

  Future<void> getSearchResult() async {
    if (currentSearch.isEmpty) {
      await refresh();
      return;
    }
    final fun = getSearchFun();
    final response = await fun;
    response.when(left: (left) {
      log(left.toString());
      feedEntity.updateDiscussionList(null);
      postsCardModel = feedEntity.convertToPostCardList();
      notifyListeners();
    }, right: (right) {
      log(right.toString());
      final res = right as FeedEntity;
      feedEntity.updateDiscussionList(res);
      postsCardModel = feedEntity.convertToPostCardList();
      notifyListeners();
    });
  }

  void changeScreen(FeedTypeEnum newFeedType) {
    feedType = newFeedType;
    feedEntity.content.clear();
    page = 0;
    getFeed();
    page++;
    notifyListeners();
  }
}