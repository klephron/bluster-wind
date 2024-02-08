import 'package:freezed_annotation/freezed_annotation.dart';
part 'network_error.freezed.dart';


@freezed
class NetworkError with _$NetworkError{
  factory NetworkError.noInternetConnection() = _NetworkErrorNoInternetConnection;
  factory NetworkError.unauthorized() = _NetworkErrorUnauthorized;
  factory NetworkError.badRequest() = _NetworkErrorBadRequest;
  factory NetworkError.notFound() = _NetworkErrorNotFound;
  factory NetworkError.other({int? errorCode}) = _NetworkErrorOther;

}