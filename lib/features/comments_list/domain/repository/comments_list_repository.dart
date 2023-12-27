
import 'package:bluster_mobile/core/network/dto/comments_list/comments_list_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/features/comments_list/domain/entity/comment_entity.dart';

abstract class CommentsListRepository {
  Future<Either<DataError, CommentsResponse>> getComments(int discussionId, int page, int countOnPage);

  Future<Either<DataError, bool>> comment( CommentEntityRequest entity, int discussionId );
}