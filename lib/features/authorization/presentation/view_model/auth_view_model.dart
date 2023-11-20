import 'dart:developer';

import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/domain/interactors/auth_interactor_impl.dart';
import 'package:bluster_mobile/features/authorization/domain/entity/auth_entity.dart';
import 'package:flutter/cupertino.dart';

class AuthorizationViewModel extends ChangeNotifier {
  bool isButtonEnabled = false;

  bool _loginFilled = false;
  bool _passwordFilled = false;
  bool isAuth = false;

  String loginString = "";
  String passwordString = "";
  String errorMessage = "";

  void checkFields() {
    _loginFilled = loginString.isNotEmpty;
    _passwordFilled = passwordString.isNotEmpty;

    isButtonEnabled = _passwordFilled && _loginFilled;
    notifyListeners();
  }

  String getErrorType(DataError? e) {
    String errorType = e?.when(
      noData: () => "Нет данных",
      network: (_, ne) => "${ne?.message}",
      other: (_, __) => "Неизвестная ошибка",
    ) ??
        "";
    return errorType;
  }

  Future<void> login() async {
    final response = await authInteractorImpl
        .login(AuthEntity(username: loginString, password: passwordString));
    response.when(
        left: (left) {
          errorMessage = getErrorType(left);
          notifyListeners();
        },
        right: (right) {
          isAuth = true;
    });
  }
}
