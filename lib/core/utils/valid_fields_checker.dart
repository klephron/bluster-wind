
class ValidFieldsChecker{
  /// проверка email на валидность
  static bool isValidEmail(String email) {
    final RegExp emailRegex = RegExp(
      r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
      caseSensitive: false,
      multiLine: false,
    );

    return emailRegex.hasMatch(email);
  }

  /// проверка даты на валидность ДД.ММ.ГГГГ
  static bool isValidDateFormat(String date) {
    try {
      List<String> parts = date.split('.');
      if (parts.length != 3) {
        return false;
      }

      int day = int.parse(parts[0]);
      int month = int.parse(parts[1]);
      int year = int.parse(parts[2]);

      if (day < 1 || day > 31) return false;
      if (month < 1 || month > 12) return false;
      if (year < 1800 || year > DateTime.now().year) return false;

      // Проверка на количество дней в месяце
      List<int> daysInMonth = [31, (year % 4 == 0 && year % 100 != 0 || year % 400 == 0) ? 29 : 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
      if (day > daysInMonth[month - 1]) return false;

      return true;
    } catch (e) {
      return false;
    }
  }

  static bool isValidPhone(String phone){
    try{
      RegExp regex = RegExp(r'^\+7\d{10}$');
      return regex.hasMatch(phone);
    }catch(e){
      return false;
    }
  }
}