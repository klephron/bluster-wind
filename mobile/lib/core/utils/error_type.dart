
import 'package:bluster_mobile/network/errors/data_error.dart';

String getErrorType(DataError? e) {
  String errorType = e?.when(
    noData: () => "Нет данных",
    network: (_, ne) => "${ne?.message}",
    other: (_, __) => "Неизвестная ошибка",
  ) ??
      "";
  return errorType;
}