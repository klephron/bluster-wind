import 'dart:developer';

import 'package:bluster_mobile/domain/interactors/auth_interactor_impl.dart';
import 'package:bluster_mobile/features/authorization/domain/entity/auth_entity.dart';
import 'package:flutter/cupertino.dart';

class AuthorizationViewModel extends ChangeNotifier {
  bool isButtonEnabled = false;

  bool _loginFilled = false;
  bool _passwordFilled = false;

  String loginString = "";
  String passwordString = "";

  void checkFields() {
    _loginFilled = loginString.isNotEmpty;
    _passwordFilled = passwordString.isNotEmpty;

    isButtonEnabled = _passwordFilled && _loginFilled;
    notifyListeners();
  }

  Future<void> login() async {
    final response = await authInteractorImpl
        .login(AuthEntity(username: loginString, password: passwordString));
    response.when(
        left: (left) {
          //TODO: ERROR HANDLING
        },
        right: (right) {
          //TODO: SUCCESS HANDLING
    });
  }
}
