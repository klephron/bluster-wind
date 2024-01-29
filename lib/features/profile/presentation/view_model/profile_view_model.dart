import 'dart:developer';

import 'package:bluster_mobile/core/ui/post_card/ReactionEnum.dart';
import 'package:bluster_mobile/domain/entity/report/report_discussion_entity.dart';
import 'package:bluster_mobile/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/core/ui/post_card/post_card_model.dart';
import 'package:bluster_mobile/domain/interactors/profile_interactor_impl.dart';
import 'package:bluster_mobile/features/profile/domain/entity/discussion_list_entity.dart';
import 'package:bluster_mobile/features/profile/presentation/model/profile_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/utils/age_plural.dart';
import 'package:flutter/material.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileModel profileModel = ProfileModel();
  final discussionsListEntity = DiscussionListEntity(content: []);
  List<PostCardModel> postsCardModel = [];
  int page = 0;
  int size = 6;

  Future<void> getProfile() async {
    final response = await profileInteractorImpl.getProfile();
    response.when(left: (left) {
      log("Error while getting profile.");
    }, right: (right) {
      final res = right as ProfileResponse;
      profileModel.updateProfile(res);
    });
    notifyListeners();
  }

  Future<void> getProfileById(int userId) async {
    final response = await profileInteractorImpl.getProfileById(userId);
    response.when(left: (left) {
      log("Error while getting profile by id.");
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
          log("Error while following user.");
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully followed");
        }
    );
    notifyListeners();
  }

  Future<void> unfollowUser(int unfollowId) async {
    final response = await profileInteractorImpl.unfollowUser(unfollowId);
    response.when(
        left: (left) {
          log("Error while unfollowing user.");
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully unfollowed");
        }
    );
    notifyListeners();
  }

  Future<void> refresh(AccountType accountType, int userId, bool fullRefresh) async {
    if(fullRefresh) {
      discussionsListEntity.content.clear();
      page = 0;
    }
    switch (accountType) {
      case AccountType.mine:
        await getProfile();
        getDiscussions(profileModel.id ?? 0);
        break;
      case AccountType.other:
        await getProfileById(userId);
        getDiscussions(userId);
        break;
    }
    if(fullRefresh) page++;
  }

  Future<void> getDiscussions(int userId) async {
    final response = await profileInteractorImpl.getDiscussions(userId, page, size);
    response.when(
        left: (left) {
          log("Error while getting discussions list.");
        },
        right: (right){
          final result = right as DiscussionListEntity;
          discussionsListEntity.updateDiscussionList(result);
          postsCardModel = discussionsListEntity.convertToPostCardList();
        }
    );
    notifyListeners();
  }

  Future<void> reactDiscussion(int discussionId, ReactionEnum reaction) async {
    final response = await profileInteractorImpl.reactDiscussion(discussionId, reaction.name);
    response.when(
        left: (left) {
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully reacted");
        }
    );
  }

  Future<void> reportDiscussion(int discussionId, ReportDiscussionEntity entity) async {
    final response = await profileInteractorImpl.reportDiscussion(discussionId, entity);
    response.when(
        left: (left) {
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully reported");
        }
    );
  }

  String? getAge() {
    try{
      DateTime today = DateTime.now();
      if (profileModel.birthDate == null) {
        return null;
      }
      DateTime? birthDate = profileModel.birthDate;
      int age = today.year - birthDate!.year;

      if (today.month < birthDate.month ||
          (today.month == birthDate.month && today.day < birthDate.day)) {
        age--;
      }
      return age.pluralAge();
    }
    on Exception catch (_){
      return null;
    }
  }
}
