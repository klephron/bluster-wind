import 'dart:developer';

import 'package:bluster_mobile/core/ui/post_card/ReactionEnum.dart';
import 'package:bluster_mobile/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/domain/interactors/profile_interactor_impl.dart';
import 'package:bluster_mobile/features/profile/presentation/model/profile_model.dart';
import 'package:bluster_mobile/utils/age_plural.dart';
import 'package:flutter/cupertino.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileModel profileModel = ProfileModel();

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
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully followed");
        }
    );
  }

  Future<void> unfollowUser(int unfollowId) async {
    final response = await profileInteractorImpl.unfollowUser(unfollowId);
    response.when(
        left: (left) {
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully unfollowed");
        }
    );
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

  Future<void> reportDiscussion(int discussionId) async {
    final response = await profileInteractorImpl.reportDiscussion(discussionId);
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
    DateTime today = DateTime.now();
    if (profileModel.birthDate == null || profileModel.birthDate!.isEmpty) {
      return null;
    }
    DateTime birthDate = DateTime.parse(profileModel.birthDate ?? "");
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age.pluralAge();
  }
}
