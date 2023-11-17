
import 'package:bluster_mobile/domain/interactors/profile_interactor_impl.dart';
import 'package:bluster_mobile/features/profile/presentation/model/main_profile_model.dart';
import 'package:flutter/cupertino.dart';

class ProfileViewModel extends ChangeNotifier{

  final ProfileModel profileModel = ProfileModel();

  Future<void> getProfile() async {
    final response = await profileInteractorImpl.getProfile();
    response.when(
        left: (left) {

        },
        right: (right) {

        }
    );

    notifyListeners();
  }

}