import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/voting_entity.dart';

abstract class VotingRepository {
  Future<Either<DataError, bool>> voting(VotingEntity entity);
}
