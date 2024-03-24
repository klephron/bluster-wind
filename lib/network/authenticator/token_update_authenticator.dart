import 'dart:async';

import 'package:bluster_mobile/app/main_app.dart';
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/data/repository/token_repository_impl.dart';
import 'package:chopper/chopper.dart';
import 'package:logger/logger.dart';

class TokenUpdateAuthenticator extends Authenticator {
  int countRefreshAttempts = 0;

  @override
  FutureOr<Request?> authenticate(Request request, Response<dynamic> response,
      [Request? originalRequest]) async {
    if (response.statusCode == 401) {
      final refreshResponse = await tokenRepositoryImpl.refreshToken();
      return refreshResponse.when(left: (left) async {
        if (countRefreshAttempts < 5) {
          countRefreshAttempts++;
          return request;
        } else {
          countRefreshAttempts = 0;
          final logoutResponse = await tokenRepositoryImpl.logout();
          logoutResponse.when(left: (left) {
            Logger().d("Error while logout on server.");
          }, right: (left) {
            Logger().d("Successfully logged out on server.");
          });
          navigatorKey.currentState?.pushNamedAndRemoveUntil(NavRoute.auth.name, (route) => false);
          return null;
        }
      }, right: (right) {
        return request;
      });
    }
    return null;
  }
}
