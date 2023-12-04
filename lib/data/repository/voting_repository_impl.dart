import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/poll_voting.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/features/discussion/domain/voting_entity.dart';
import 'package:bluster_mobile/features/discussion/domain/voting_repository.dart';

class VotingRepositoryImpl extends RepositoryRequest
    implements VotingRepository {
  final PollVotingService api = PollVotingService.create();
  @override
  Future<Either<DataError, bool>> voting(VotingEntity entity) async {
    final response = await request(
        api.vote(entity.toJson()["poll"], entity.toJson()["pollOptionId"]));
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

final votingRepositoryImpl = VotingRepositoryImpl();
