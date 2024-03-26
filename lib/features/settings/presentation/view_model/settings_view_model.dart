import 'dart:developer';
import 'package:bluster_mobile/domain/interactors/settings_interactor_impl.dart';
import 'package:flutter/material.dart';

class SettingsViewModel extends ChangeNotifier {
  Future<void> logout() async {
    final response = await settingsInteractorImpl.logout();
    response.when(left: (left) {
      log("Error while logging out.");
    }, right: (right) {
      log("Successfully logged out.");
    });
  }
}
