import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/auth_service/auth_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/features/authorization/domain/entity/auth_entity.dart';
import 'package:bluster_mobile/features/authorization/domain/repository/auth_repository.dart';

class AuthRepositoryImpl extends RepositoryRequest implements AuthRepository {
  final AuthApiService api = AuthApiService.create();
  @override
  Future<Either<DataError, bool>> login(AuthEntity entity) async {
    final response = await request(api.login(entity.toJson()));
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      spStorage.setToken(right["token"]);
      return Either.right(true);
    });
  }
}

final authRepositoryImpl = AuthRepositoryImpl();
