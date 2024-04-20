
import 'package:bluster_mobile/core/utils/error_type.dart';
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

  Future<void> login() async {
    final response = await authInteractorImpl
        .login(LoginEntity(username: loginString.trim(), password: passwordString.trim()));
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
