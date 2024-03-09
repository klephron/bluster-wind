import 'dart:async';

import 'package:bluster_mobile/data/repository/auth_repository_impl.dart';
import 'package:chopper/chopper.dart';
import 'package:logger/logger.dart';


class TokenUpdateAuthenticator extends Authenticator {
  int count = 0;
  @override
  FutureOr<Request?> authenticate(Request request, Response<dynamic> response,
      [Request? originalRequest]) async {
    if (response.statusCode == 401) {
      final response = await authRepositoryImpl.refreshToken();
      Logger().d(count);
      return response.when(left: (left) {
        if (count < 10) {
          count++;
          return request;
        } else {
          count = 0;
          return null;
        }
      }, right: (right) {
        return request;
      });
    }
    return null;
  }
}
