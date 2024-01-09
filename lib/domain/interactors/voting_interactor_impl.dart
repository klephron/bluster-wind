import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/voting_repository_impl.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/voting_entity.dart';
import 'package:bluster_mobile/features/discussion/domain/interactor/voting_interactor.dart';

class VotingInteractorImpl implements VotingInteractor {
  @override
  Future<Either<DataError, bool>> voting(VotingEntity entity) async {
    return await votingRepositoryImpl.voting(entity);
  }
}

final votingInteractorImpl = VotingInteractorImpl();
