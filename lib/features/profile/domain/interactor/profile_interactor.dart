
import 'package:bluster_mobile/domain/entity/report/report_discussion_entity.dart';
import 'package:bluster_mobile/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/features/profile/domain/entity/discussion_list_entity.dart';

abstract class ProfileInteractor{
  Future<Either<DataError, ProfileResponse>> getProfile();

  Future<Either<DataError, ProfileResponse>> getProfileById(int userId);

  Future<Either<DataError, bool>> followUser(int followId);

  Future<Either<DataError, bool>> unfollowUser(int unfollowId);

  Future<Either<DataError, DiscussionListEntity>> getDiscussions(int userId, int page, int size );

  Future<Either<DataError, bool>> reactDiscussion( int discussionId, String reaction );

  Future<Either<DataError, bool>> reportDiscussion( int discussionId, ReportDiscussionEntity entity );
}