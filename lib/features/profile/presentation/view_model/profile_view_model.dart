import 'dart:developer';

import 'package:bluster_mobile/core/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/domain/interactors/profile_interactor_impl.dart';
import 'package:bluster_mobile/features/profile/presentation/model/main_profile_model.dart';
import 'package:flutter/cupertino.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileModel profileModel = ProfileModel(followsYou: false, isFollowed: false);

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

  Future<void> unfollowUser(int followId) async {
    final response = await profileInteractorImpl.unfollowUser(followId);
    response.when(
        left: (left) {
          debugPrint(left.toString());
        },
        right: (right){
          debugPrint("Successfully unfollowed");
        }
    );
  }

  String? getAge() {
    DateTime today = DateTime.now();
    if(profileModel.birthDate == null){
      return null;
    }
    else if(profileModel.birthDate!.isEmpty){
      return null;
    }
    DateTime birthDate = DateTime.parse(profileModel.birthDate ?? "");
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }

    String ageStr = age.toString();
    if (age % 10 == 1 && age != 11) {
      ageStr = '$age год';
    } else if ((age % 10 >= 2 && age % 10 <= 4) && !(age >= 12 && age <= 14)) {
      ageStr = '$age года';
    } else {
      ageStr = '$age лет';
    }

    return ageStr;
  }
}
