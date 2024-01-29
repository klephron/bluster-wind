
import 'package:bluster_mobile/data/mappers/report_mapper.dart';
import 'package:bluster_mobile/domain/entity/report/report_discussion_entity.dart';
import 'package:bluster_mobile/domain/repository/post_card_repository.dart';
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
  Future<Either<DataError, bool>> follow(int followId) async{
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
  Future<Either<DataError, bool>> unfollow(int unfollowId) async{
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
  Future<Either<DataError, bool>> reactDiscussion(int discussionId, String reaction) async{
    final response = await request(reactApi.reactDiscussion(discussionId, reaction));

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