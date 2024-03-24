
import 'package:bluster_mobile/network/authenticator/token_update_authenticator.dart';
import 'package:bluster_mobile/network/converters/encoded_converter.dart';
import 'package:bluster_mobile/network/converters/json_data_converter.dart';
import 'package:bluster_mobile/network/converters/network_error_converter.dart';
import 'package:bluster_mobile/network/interceptors/token_interceptor.dart';
import 'package:bluster_mobile/network/response/network_response.dart';
import 'package:chopper/chopper.dart';

typedef JsonFactory<T> = T Function(Map<String, dynamic> json);

final Map<Type, JsonFactory> factories = {
  NetworkResponse: NetworkResponse.fromJson
};

final chopperClient = ChopperClient(
  baseUrl: Uri.parse("http://90.156.229.249:8871"),
  services: [],
  converter: JsonDataConverter(factories),
  interceptors: [
    const TokenInterceptor(),
    HttpLoggingInterceptor()
  ],
  errorConverter: NetworkErrorConverter(),
  authenticator: TokenUpdateAuthenticator()
);

final tokenClient = ChopperClient(
  baseUrl: Uri.parse("http://90.156.229.249:8080"),
  services: [],
  converter: EncodedConverter(factories),
  interceptors: [
    HttpLoggingInterceptor()
  ],
  errorConverter: NetworkErrorConverter(),
);
