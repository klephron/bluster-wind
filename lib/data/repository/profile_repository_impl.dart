
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl extends RepositoryRequest implements ProfileRepository{
  @override
  Future<Either<DataError, bool>> getProfile() {
    // TODO: implement getProfile
    throw UnimplementedError();
  }

}

final profileRepositoryImpl = ProfileRepositoryImpl();