import 'package:bluster_mobile/core/network/converters/json_data_converter.dart';
import 'package:bluster_mobile/core/network/converters/network_error_converter.dart';
import 'package:bluster_mobile/core/network/response/network_response.dart';
import 'package:riverpod/riverpod.dart';
import 'package:chopper/chopper.dart';

typedef JsonFactory<T> = T Function(Map<String, dynamic> json);

final chopperClient = Provider((ref) {
  final Map<Type, JsonFactory> factories = {
    NetworkResponse: NetworkResponse.fromJson
  };
  return ChopperClient(
    baseUrl: Uri.parse(/*TODO: add server link*/ ""),
    services: [],
    converter: JsonDataConverter(factories),
    interceptors: [],
    errorConverter: NetworkErrorConverter(),
  );
});
