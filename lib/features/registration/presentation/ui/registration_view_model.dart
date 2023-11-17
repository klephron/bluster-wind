import 'dart:developer';

import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/domain/interactors/registration_interactor_impl.dart';
import 'package:bluster_mobile/features/registration/domain/entity/registration_entity.dart';
import 'package:bluster_mobile/features/registration/presentation/resources/strings.dart';
import 'package:flutter/cupertino.dart';

class RegistrationViewModel extends ChangeNotifier {
  String phone = "";
  String username = "";
  String birthDate = "";
  String location = "";
  String gender = "";
  String password = "";
  String confirmPassword = "";
  String errorMessage = "";

  bool isButtonEnabled = false;
  bool isPasswordConfirmed = true;

  void checkFields() {
    isButtonEnabled = phone.isNotEmpty &&
        username.isNotEmpty &&
        birthDate.isNotEmpty &&
        location.isNotEmpty &&
        gender.isNotEmpty &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty;
    notifyListeners();
  }

  void checkPassword() {
    //TODO: >6 символов, проверка на латиницу и пробелы
  }

  void checkConfirmPassword() {
    if (password == confirmPassword) {
      isPasswordConfirmed = true;
    }
    else {
      errorMessage = RegistrationStrings.wrongPassword;
      isPasswordConfirmed = false;
    }
  }

  void checkUsername() {
    //TODO: проверка на латиницу
  }


  String getErrorType(DataError? e) {
    String errorType = e?.when(
      noData: () => "Нет данных",
      network: (_, ne) => "Ошибка сети: ${ne?.message}",
      other: (_, __) => "Неизвестная ошибка",
    ) ??
        "";
    log("ERROR TYPE: $errorType");
    return errorType;
  }

  Future<void> register() async {
    final response = await registrationInteractorImpl.register(
        RegistrationEntity(
            phone: phone,
            username: username,
            birthDate: birthDate,
            location: location,
            sex: gender,
            password: password));
    response.when(
        left: (left) {
          errorMessage = getErrorType(left);
          notifyListeners();
        },
        right: (right) {
          //TODO
        });
  }
}
