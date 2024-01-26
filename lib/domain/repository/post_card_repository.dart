
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class PostCardRepository {

  Future<Either<DataError, bool>> follow( int followId );

  Future<Either<DataError, bool>> unfollow( int unfollowId );

  Future<Either<DataError, bool>> reactDiscussion( int discussionId, String reaction );

  Future<Either<DataError, bool>> reportDiscussion( int discussionId );

}