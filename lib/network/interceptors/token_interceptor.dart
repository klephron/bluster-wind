import 'dart:async';

import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/core/utils/token_type.dart';
import 'package:chopper/chopper.dart';

class TokenInterceptor implements RequestInterceptor {
  const TokenInterceptor();

  @override
  FutureOr<Request> onRequest(Request request) {
    final token = spStorage.getToken(TokenType.ACCESS_TOKEN) ?? "";
    final headers = Map<String, String>.from(request.headers);
    if(token.isNotEmpty){
      headers['Authorization'] = 'Bearer $token';
    }

    return request.copyWith(headers: headers);
  }
}