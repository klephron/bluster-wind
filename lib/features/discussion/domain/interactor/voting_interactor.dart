import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/voting_entity.dart';
import 'package:chopper/chopper.dart';

abstract class VotingInteractor {
  Future<Either<DataError, bool>> voting(VotingEntity entity);
}
