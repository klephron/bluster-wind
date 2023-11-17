
import 'package:bluster_mobile/core/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/profile_repository_impl.dart';
import 'package:bluster_mobile/features/profile/domain/interactor/profile_interactor.dart';

class ProfileInteractorImpl implements ProfileInteractor{
  @override
  Future<Either<DataError, ProfileResponse>> getProfile() async{
    return await profileRepositoryImpl.getProfile();
  }
}

final profileInteractorImpl = ProfileInteractorImpl();