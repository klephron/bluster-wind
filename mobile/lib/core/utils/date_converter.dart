
import 'package:bluster_mobile/core/utils/age_plural.dart';
import 'package:logger/logger.dart';

class DateConverter {
  /// convert timestamp to String date (e.g 1085011200.0 -> 20.05.2004)
  static String? timestampToDateString(double? timestamp) {
    try{
      DateTime convertedDate =
      DateTime.fromMillisecondsSinceEpoch((timestamp! * 1000).toInt());
      return '${convertedDate.day.toString().padLeft(2, '0')}.${convertedDate.month.toString().padLeft(2, '0')}.${convertedDate.year}';
    }catch(e){
      return null;
    }

  }

  /// convert String date to timestamp (e.g 20.05.2004 -> 1085011200.0)
  static double? dateStringToTimestamp(String? dateString) {
    try{
      List<String> parts = dateString!.split('.');
      int day = int.parse(parts[0]);
      int month = int.parse(parts[1]);
      int year = int.parse(parts[2]);
      DateTime date = DateTime(year, month, day);
      return date.millisecondsSinceEpoch / 1000.0;
    }catch(e){
      Logger().e('Error while converting date',error: 'Error while converting date: $e');
      return null;
    }
  }

  /// convert datetime to string
  static String? datetimeToString(DateTime? dateTime) {
    try{
      String day = dateTime!.day.toString().padLeft(2, '0');
      String month = dateTime.month.toString().padLeft(2, '0');
      String year = dateTime.year.toString();
      return '$day.$month.$year';
    }catch(e){
      Logger().e('Error while converting date',error: 'Error while converting date in datetimeToString(): $e');
      return null;
    }
  }

  ///convert date string DD.MM.YYYY to DateTime
  static DateTime? dateStringToDatetime(String? dateString) {
    try{
      List<String> parts = dateString!.split('.');
      if (parts.length != 3) {
        Logger().e('Error while converting date',error: 'Error while converting date in dateStringToDatetime()');
        return null;
      }

      int day = int.parse(parts[0]);
      int month = int.parse(parts[1]);
      int year = int.parse(parts[2]);

      return DateTime(year, month, day);
    }
    catch (e){
      Logger().e('Error while converting date',error: 'Error while converting date in dateStringToDatetime(): $e');
      return null;
    }
  }

  ///convert timestamp to DateTime
  static DateTime? timestampToDatetime(double? timestamp){
    try{
      return DateTime.fromMillisecondsSinceEpoch((timestamp! * 1000).toInt());
    }
    catch(e){
      Logger().e('Error while converting date',error: 'Error while converting date in timestampToDatetime(): $e');
      return null;
    }
  }

  ///convert DateTime to String (e.g "2023-11-04T02:40:09+03:00")
  static String dateTimeToStringWithTimezone({required DateTime? dateTime, String hours = "00", String minutes = "00"}) {
    try{
      DateTime selectedDateTime = DateTime(
        dateTime!.year,
        dateTime.month,
        dateTime.day,
        int.parse(hours),
        int.parse(minutes),
      );

      // Добавление часового пояса в виде "+03:00"
      Duration offset = DateTime.now().timeZoneOffset;
      String formattedDateTime = selectedDateTime.toIso8601String();
      String offsetString =
          '${offset.isNegative ? '-' : '+'}${offset.inHours.abs().toString().padLeft(2, '0')}:${offset.inMinutes.remainder(60).abs().toString().padLeft(1, '0')}';

      formattedDateTime =
          formattedDateTime.substring(0, formattedDateTime.length - 1) +
              offsetString +
              formattedDateTime.substring(formattedDateTime.length - 1);

      return formattedDateTime;
    }
    catch(e){
      Logger().e('Error while converting date',error: 'Error while converting date in dateTimeToStringWithTimezone(): $e');
      return "";
    }
  }

  ///get age from birthdate
  static String? getAge(DateTime? birthDate) {
    try{
      DateTime today = DateTime.now();
      if (birthDate == null) {
        return null;
      }
      int age = today.year - birthDate.year;

      if (today.month < birthDate.month ||
          (today.month == birthDate.month && today.day < birthDate.day)) {
        age--;
      }
      return age.pluralAge();
    }
    on Exception catch (_){
      return null;
    }
  }
}
