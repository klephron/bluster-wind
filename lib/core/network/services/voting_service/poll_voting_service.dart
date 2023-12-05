import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';
part '../poll_voting_service.chopper.dart';

@ChopperApi(baseUrl: "api/v1/poll/{pollId}/vote")
abstract class PollVotingService extends ChopperService {
  @Post(path: "/poll/{pollId}/vote?pollOptionId={pollOptionId}")
  Future<Response> vote(
      @Path("pollId") int pollId, @Path("pollOptionId") int pollOptionId);
  static PollVotingService create() {
    return _$PollVotingService(chopperClient);
  }
}
