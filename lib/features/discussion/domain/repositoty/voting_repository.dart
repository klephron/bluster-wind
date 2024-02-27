import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class VotingRepository {
  Future<Either<DataError, bool>> voteInPoll(int pollId, int pollOptionId);
}
