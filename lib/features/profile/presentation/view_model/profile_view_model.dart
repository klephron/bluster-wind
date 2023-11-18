
import 'dart:developer';

import 'package:bluster_mobile/core/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/domain/interactors/profile_interactor_impl.dart';
import 'package:bluster_mobile/features/profile/presentation/model/main_profile_model.dart';
import 'package:flutter/cupertino.dart';

class ProfileViewModel extends ChangeNotifier{

  final ProfileModel profileModel = ProfileModel();

  Future<void> getProfile() async {
    final response = await profileInteractorImpl.getProfile();
    response.when(
        left: (left) {
          log("Error while getting profile.");
        },
        right: (right) {
          final res = right as ProfileResponse;
          profileModel.updateProfile(res);
        }
    );
  }

  Future<void> getProfileById(int userId) async {
    final response = await profileInteractorImpl.getProfileById(userId);
    response.when(
        left: (left) {
          log("Error while getting profile by id.");
        },
        right: (right) {
          final res = right as ProfileResponse;
          profileModel.updateProfile(res);
        }
    );
  }
}