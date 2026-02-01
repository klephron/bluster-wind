
import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/domain/interactors/registration_interactor_impl.dart';
import 'package:bluster_mobile/features/registration/domain/entity/registration_entity.dart';
import 'package:bluster_mobile/features/registration/presentation/resources/strings.dart';
import 'package:flutter/cupertino.dart';

class RegistrationViewModel extends ChangeNotifier {
  String phone = "";
  String username = "";
  String firstname = "";
  String lastname = "";
  String birthDate = "";
  String location = "";
  String gender = "";
  String password = "";
  String confirmPassword = "";
  String errorMessage = "";

  bool isButtonEnabled = false;
  bool isPasswordConfirmed = true;
  bool isUsernameValid = false;
  bool isPasswordValid = false;
  bool isUserRegister = false;
  bool isBirthdayValid = false;
  bool isPhoneValid = false;

  void checkFields() {
    isButtonEnabled = phone.isNotEmpty &&
        username.isNotEmpty &&
        firstname.isNotEmpty &&
        lastname.isNotEmpty &&
        birthDate.isNotEmpty &&
        location.isNotEmpty &&
        gender.isNotEmpty &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty &&
        isUsernameValid &&
        isBirthdayValid &&
        isPasswordValid &&
        isPhoneValid;
    notifyListeners();
  }

  void checkPassword(String input) {
    RegExp passwordRegex = RegExp(r'^[a-zA-Z0-9]{6,}$');
    if (!passwordRegex.hasMatch(input)) {
      errorMessage = RegistrationStrings.invalidPassword;
    } else {
      isPasswordValid = true;
      errorMessage = "";
    }
    notifyListeners();
  }

  void checkConfirmPassword() {
    if (password == confirmPassword) {
      isPasswordConfirmed = true;
    } else {
      errorMessage = RegistrationStrings.wrongPassword;
      isPasswordConfirmed = false;
    }
  }

  void checkUsername(String input) {
    RegExp usernameRegex = RegExp(r'^[a-zA-Z][a-zA-Z0-9]{3,24}$');
    if (!usernameRegex.hasMatch(input)) {
      errorMessage = RegistrationStrings.invalidUsername;
    } else {
      isUsernameValid = true;
      errorMessage = "";
    }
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

  Future<void> register() async {
    final response = await registrationInteractorImpl.register(
        RegistrationEntity(
            phone: phone,
            username: username,
            firstname: firstname,
            lastname: lastname,
            birthDate: DateConverter.dateStringToTimestamp(birthDate) ?? 0,
            location: location,
            sex: gender,
            password: password));
    response.when(left: (left) {
      errorMessage = getErrorType(left);
      notifyListeners();
    }, right: (right) {
      isUserRegister = true;
    });
  }
}
