import 'package:bluster_mobile/core/network/converters/json_data_converter.dart';
import 'package:bluster_mobile/core/network/converters/network_error_converter.dart';
import 'package:bluster_mobile/core/network/response/network_response.dart';
import 'package:chopper/chopper.dart';

typedef JsonFactory<T> = T Function(Map<String, dynamic> json);

final Map<Type, JsonFactory> factories = {
  NetworkResponse: NetworkResponse.fromJson
};

final chopperClient = ChopperClient(
  baseUrl: Uri.parse(/*TODO: add server link*/ "https:/google.com"),
  services: [],
  converter: JsonDataConverter(factories),
  interceptors: [
    const HeadersInterceptor({'Bearer' : /*TODO*/" token"}),
    HttpLoggingInterceptor()
  ],
  errorConverter: NetworkErrorConverter(),
);
