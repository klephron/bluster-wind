
import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/core/utils/token_type.dart';
import 'package:bluster_mobile/features/token/domain/token_repository.dart';
import 'package:bluster_mobile/network/dto/auth/grant_type.dart';
import 'package:bluster_mobile/network/dto/auth/logout_request.dart';
import 'package:bluster_mobile/network/dto/auth/refresh_token_request.dart';
import 'package:bluster_mobile/network/dto/auth/token_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/auth_service/auth_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';

class TokenRepositoryImpl extends RepositoryRequest implements TokenRepository {
  final AuthApiService api = AuthApiService.create();

  @override
  Future<Either<DataError, bool>> refreshToken() async {
    final refreshToken = spStorage.getToken(TokenType.REFRESH_TOKEN);
    if (refreshToken == null) {
      return Either.left(DataError.noData());
    }
    final response = await request(api.refreshToken(RefreshTokenRequest(
      grantType: GrantType.refreshToken,
      clientId: clientId,
      refreshToken: refreshToken,
    ).toJson()));

    return response.when(
      left: (left) {
        return Either.left(left);
      },
      right: (right) {
        if (right == null) {
          return Either.left(DataError.noData());
        }
        TokenResponse result = TokenResponse.fromJson(right);
        if((result.accessToken?.isEmpty ?? true) || (result.refreshToken?.isEmpty ?? true)){
          return Either.left(DataError.noData());
        }
        else{
          spStorage.setToken(result.accessToken ?? "", TokenType.ACCESS_TOKEN);
          spStorage.setToken(result.refreshToken ?? "", TokenType.REFRESH_TOKEN);
          return Either.right(true);
        }
      },
    );
  }

  @override
  Future<Either<DataError, bool>> logout() async{
    final refreshToken = spStorage.getToken(TokenType.REFRESH_TOKEN);
    if (refreshToken == null) {
      spStorage.clearStorage();
      return Either.left(DataError.noData());
    }
    final response = await request(api.logout(LogoutRequest(
      clientId: clientId,
      refreshToken: refreshToken,
    ).toJson()));

    return response.when(
      left: (left) {
        spStorage.clearStorage();
        return Either.left(left);
      },
      right: (right) {
        if (right == null) {
          spStorage.clearStorage();
          return Either.left(DataError.noData());
        }
        spStorage.clearStorage();
        return Either.right(true);
      },
    );
  }
}

final tokenRepositoryImpl = TokenRepositoryImpl();