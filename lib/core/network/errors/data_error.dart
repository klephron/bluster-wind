import 'package:bluster_mobile/core/network/errors/network_error.dart';
import 'package:bluster_mobile/core/network/response/network_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'data_error.freezed.dart';

@freezed
class DataError with _$DataError{
  factory DataError.noData() = _ErrorNoData;
  factory DataError.network({
    NetworkError? networkError,
    NetworkResponse? networkResponse,
  }) = _ErrorNetwork;
  factory DataError.other ({dynamic object, StackTrace? stackTrace}) = _ErrorOther;
}
