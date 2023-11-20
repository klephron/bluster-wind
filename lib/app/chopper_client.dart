import 'package:bluster_mobile/core/network/converters/json_data_converter.dart';
import 'package:bluster_mobile/core/network/converters/network_error_converter.dart';
import 'package:bluster_mobile/core/network/interceptors/auth_token_interceptor.dart';
import 'package:bluster_mobile/core/network/interceptors/logging_interceptor.dart';
import 'package:bluster_mobile/core/network/response/network_response.dart';
import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:chopper/chopper.dart';

typedef JsonFactory<T> = T Function(Map<String, dynamic> json);

final Map<Type, JsonFactory> factories = {
  NetworkResponse: NetworkResponse.fromJson
};

final chopperClient = ChopperClient(
  baseUrl: Uri.parse("http://90.156.229.249:8097"),
  services: [],
  converter: JsonDataConverter(factories),
  interceptors: [
    AuthTokenInterceptor(),
    LoggingInterceptor(),// по необходимости
    HttpLoggingInterceptor()
  ],
  errorConverter: NetworkErrorConverter(),
);
