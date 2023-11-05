import 'dart:async';
import 'dart:developer';

import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/errors/network_error.dart';
import 'package:bluster_mobile/core/network/response/network_response.dart';
import 'package:chopper/chopper.dart';
class NetworkErrorConverter implements ErrorConverter {
  final _jsonConverter = JsonConverter();

  @override
  FutureOr<Response> convertError<BodyType, InnerType>(Response response) async {
    final jsonResponse = await _jsonConverter.convertResponse(response);
    NetworkResponse? networkResponse;
    try {
      networkResponse = NetworkResponse.fromJson(jsonResponse.body);
    }
    catch (e) {

    }
    log("ERROR CODE: ${jsonResponse.statusCode}, MESSAGE: ${jsonResponse.body['message']}");
    log("BODY: ${jsonResponse.body}");
    switch (jsonResponse.statusCode) {
      case (401):
        throw DataError.network(
            networkError: NetworkError.unauthorized(),
            networkResponse: networkResponse);
      case (400):
        throw DataError.network(
            networkError: NetworkError.badRequest(),
            networkResponse: networkResponse);
      case (404):
        throw DataError.network(
            networkError: NetworkError.notFound(),
            networkResponse: networkResponse);
      default:
        throw DataError.network(
            networkError: NetworkError.other(errorCode: jsonResponse.statusCode),
            networkResponse: networkResponse);

    }
    return jsonResponse;
  }
}
