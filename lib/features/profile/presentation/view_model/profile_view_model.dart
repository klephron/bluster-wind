import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/features/tags/domain/entity/tag_entity.dart';
import 'package:bluster_mobile/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/domain/interactors/profile_interactor_impl.dart';
import 'package:bluster_mobile/features/profile/domain/entity/discussion_list_entity.dart';
import 'package:bluster_mobile/features/profile/presentation/model/profile_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileModel profileModel = ProfileModel();
  final discussionsListEntity = DiscussionListEntity(content: []);
  List<PostCardModel> postsCardModel = [];
  int page = 0;
  int size = 6;

  List<String> allTags = [];
  List<String> oldFavoriteTags = [];

  bool isSuccessEditProfile = false;  //for edit profile screen

  Future<void> refresh(AccountType accountType, int userId, bool fullRefresh) async {
    if(fullRefresh) {
      discussionsListEntity.content.clear();
      page = 0;
    }
    switch (accountType) {
      case AccountType.mine:
        await getProfile();
        getDiscussions(profileModel.id ?? 0);
        if(page == 0) {
          await getAllTags();
          await getFavoriteTags(profileModel.id ?? 0);
        }
        break;
      case AccountType.other:
        await getProfileById(userId);
        if(page == 0) {
          await getAllTags();
          await getFavoriteTags(userId);
        }
        getDiscussions(userId);
        break;
    }
    if(fullRefresh) page++;
  }

  Future<void> getProfile() async {
    final response = await profileInteractorImpl.getProfile();
    response.when(left: (left) {
      Logger().e("Error while getting profile.");
    }, right: (right) {
      final res = right as ProfileResponse;
      profileModel.updateProfile(res);
    });
    notifyListeners();
  }

  Future<void> getProfileById(int userId) async {
    final response = await profileInteractorImpl.getProfileById(userId);
    response.when(left: (left) {
      Logger().e("Error while getting profile by id.");
    }, right: (right) {
      final res = right as ProfileResponse;
      profileModel.updateProfile(res);
    });
    notifyListeners();
  }

  Future<void> followUser(int followId) async {
    final response = await profileInteractorImpl.followUser(followId);
    response.when(
        left: (left) {
          Logger().e("Error while following user.");
          debugPrint(left.toString());
        },
        right: (right){
          Logger().d("Successfully followed");
        }
    );
    notifyListeners();
  }

  Future<void> unfollowUser(int unfollowId) async {
    final response = await profileInteractorImpl.unfollowUser(unfollowId);
    response.when(
        left: (left) {
          Logger().e("Error while unfollowing user.");
          debugPrint(left.toString());
        },
        right: (right){
          Logger().d("Successfully unfollowed");
        }
    );
    notifyListeners();
  }

  Future<void> getDiscussions(int userId) async {
    final response = await profileInteractorImpl.getDiscussions(userId, page, size);
    response.when(
        left: (left) {
          Logger().e("Error while getting discussions list.");
        },
        right: (right){
          final result = right as DiscussionListEntity;
          discussionsListEntity.updateDiscussionList(result);
          postsCardModel = discussionsListEntity.convertToPostCardList();
        }
    );
    notifyListeners();
  }

  Future<void> editProfile(EditProfileEntity entity) async {
    final response = await profileInteractorImpl.editProfile(entity);
    response.when(
        left: (left) {
          Logger().e("Error while editing profile.");
        },
        right: (right){
          Logger().d("Profile edited successful.");
          isSuccessEditProfile = true;
          notifyListeners();
        }
    );
  }

  Future<void> getAllTags() async{
    allTags.clear();
    final response = await profileInteractorImpl.getAllTags();
    response.when(
        left: (left) {
          Logger().e("Error while getting tags: $left");
        },
        right: (right){
          Logger().d("Successful got tags.");
          final res = right as List<TagEntity>;
          allTags.addAll(res.map((tag) => tag.title).toList());
          notifyListeners();
        }
    );
  }

  Future<void> getFavoriteTags(int userId) async{
    oldFavoriteTags.clear();
    final response = await profileInteractorImpl.getFavoriteTags(userId);
    response.when(
        left: (left) {
          Logger().e("Error while getting favorite tags: $left");
        },
        right: (right){
          Logger().d("Successful got favorite tags.");
          final res = right as List<TagEntity>;
          oldFavoriteTags.addAll(res.map((tag) => tag.title).toList());
          notifyListeners();
        }
    );
  }

  Future<void> addFavoriteTags(List<String> tags) async{
    final response = await profileInteractorImpl.addFavoriteTags(tags.map((tag) => TagEntity(title: tag)).toList());
    response.when(
        left: (left) {
          Logger().e("Error while adding favorite tags: $left");
        },
        right: (right){
          Logger().d("Successful added favorite tags.");
        }

    );
  }

  Future<void> deleteFavoriteTag(String tag) async{
    final response = await profileInteractorImpl.deleteFavoriteTag(tag);
    response.when(
        left: (left) {
          Logger().e("Error while deleting favorite tag: $left");
        },
        right: (right){
          Logger().d("Successful deleted favorite tag.");
        }
    );
  }

  /// обновление тегов и отправка их на сервер
  void updateTags(List<String> newFavoriteTags) async{
    final removedTags = oldFavoriteTags.where((tag) => !newFavoriteTags.contains(tag)).toList();
    final addedTags = newFavoriteTags.where((tag) => !oldFavoriteTags.contains(tag)).toList();

    for (final tag in removedTags) {
      await deleteFavoriteTag(tag);
    }

    if (addedTags.isNotEmpty) {
      await addFavoriteTags(addedTags);
    }

    oldFavoriteTags = newFavoriteTags.toList();
  }
}
