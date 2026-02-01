
import 'package:bluster_mobile/common/post_card/domain/entity/report_discussion_entity.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/reaction_enum.dart';
import 'package:bluster_mobile/network/dto/reaction/reaction_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class PostCardRepository {

  Future<Either<DataError, bool>> followUser( int followId );

  Future<Either<DataError, bool>> unfollowUser( int unfollowId );

  Future<Either<DataError, ReactionResponse>> reactDiscussion( int discussionId, ReactionEnum reaction );

  Future<Either<DataError, bool>> reportDiscussion( int discussionId, ReportDiscussionEntity entity );

}