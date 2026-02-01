
import 'package:bluster_mobile/common/post_card/presentation/ui/reaction_enum.dart';
import 'package:bluster_mobile/data/mappers/report_mapper.dart';
import 'package:bluster_mobile/common/post_card/domain/entity/report_discussion_entity.dart';
import 'package:bluster_mobile/common/post_card/domain/repository/post_card_repository.dart';
import 'package:bluster_mobile/network/dto/reaction/reaction_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/follow_service/follow_api_service.dart';
import 'package:bluster_mobile/network/services/react_service/react_api_service.dart';
import 'package:bluster_mobile/network/services/report_service/report_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';

class PostCardRepositoryImpl extends RepositoryRequest implements PostCardRepository {
  FollowApiService followApi = FollowApiService.create();
  ReactApiService reactApi = ReactApiService.create();
  ReportApiService reportApi = ReportApiService.create();

  @override
  Future<Either<DataError, bool>> followUser(int followId) async{
    final response = await request(followApi.followUser(followId));

    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(true);
        }
    );
  }

  @override
  Future<Either<DataError, bool>> unfollowUser(int unfollowId) async{
    final response = await request(followApi.unfollowUser(unfollowId));

    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(true);
        }
    );
  }

  @override
  Future<Either<DataError, ReactionResponse>> reactDiscussion(int discussionId, ReactionEnum reaction) async{
    final response = await request(reactApi.reactDiscussion(discussionId, reaction.name));

    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(ReactionResponse.fromJson(right));
        }
    );
  }

  @override
  Future<Either<DataError, bool>> reportDiscussion(int discussionId, ReportDiscussionEntity entity) async{
    final response = await request(reportApi.reportDiscussion(discussionId, entity.toRequest().toJson()));

    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(true);
        }
    );
  }
}
final postCardRepositoryImpl = PostCardRepositoryImpl();