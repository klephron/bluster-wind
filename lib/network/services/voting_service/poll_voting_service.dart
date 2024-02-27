import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'poll_voting_service.chopper.dart';

@ChopperApi(baseUrl: "api/v1/poll")
abstract class PollVotingService extends ChopperService {

  @Post(path: "/{pollId}/vote", optionalBody: true)
  Future<Response> voteInPoll(
      @Path("pollId") int pollId, @Query("pollOptionId") int pollOptionId);

  static PollVotingService create() {
    return _$PollVotingService(chopperClient);
  }
}
