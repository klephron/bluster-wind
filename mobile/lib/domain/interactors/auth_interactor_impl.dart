import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/auth_repository_impl.dart';
import 'package:bluster_mobile/features/authorization/domain/entity/auth_entity.dart';
import 'package:bluster_mobile/features/authorization/domain/interactor/auth_interactor.dart';

class AuthInteractorImpl implements AuthInteractor {
  @override
  Future<Either<DataError, bool>> login(LoginEntity entity) async {
    return await authRepositoryImpl.login(entity);
  }
}

final authInteractorImpl = AuthInteractorImpl();