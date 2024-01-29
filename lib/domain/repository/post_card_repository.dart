
import 'package:bluster_mobile/domain/entity/report/report_discussion_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

// репозиторий тут, потому что он общий для нескольких фич, не знаю где его еще хранить
abstract class PostCardRepository {

  Future<Either<DataError, bool>> follow( int followId );

  Future<Either<DataError, bool>> unfollow( int unfollowId );

  Future<Either<DataError, bool>> reactDiscussion( int discussionId, String reaction );

  Future<Either<DataError, bool>> reportDiscussion( int discussionId, ReportDiscussionEntity entity );

}