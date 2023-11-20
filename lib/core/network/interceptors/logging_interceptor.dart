import 'dart:async';
import 'dart:developer';

import 'package:chopper/chopper.dart';
import 'dart:convert';

class LoggingInterceptor implements RequestInterceptor, ResponseInterceptor {
  @override
  FutureOr<Request> onRequest(Request request) async {
    log('--> ${request.method}: ${request.url}');
    log('Headers: ${jsonEncode(request.headers)}');
    log('Body: ${request.body}');
    return request;
  }

  @override
  FutureOr<Response> onResponse(Response response) async {
    log('<-- ${response.statusCode}: ${response.base.request?.url}');
    log('Headers: ${jsonEncode(response.base.headers)}');
    log('Status code: ${response.base.statusCode}');
    return response;
  }
}
