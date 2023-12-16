
import 'package:bluster_mobile/core/network/dto/comments_list/comments_list_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/comments_list_service/comments_list_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/comments_list/domain/entity/comment_entity.dart';
import 'package:bluster_mobile/features/comments_list/domain/repository/comments_list_repository.dart';
import 'package:flutter/material.dart';

class CommentsListRepositoryImpl extends RepositoryRequest implements CommentsListRepository{
  final CommentsApiService api = CommentsApiService.create();

  @override
  Future<Either<DataError, CommentsResponse>> getComments(int discussionId, int page, int countOnPage) async{
    final response = await request(api.getComments(discussionId, page, countOnPage));
    return response.when(
        left: ( left ) {
          debugPrint("left $left");
          return Either.left(left);
        },
        right: ( right ) {
          debugPrint("right $right");
          return Either.right(CommentsResponse.fromJson(right));
        }
    );
  }

  @override
  Future<Either<DataError, bool>> comment(CommentEntityRequest entity, int discussionId) async{
    final response = await request(api.comment(entity.toJson(), discussionId));
    return response.when(
        left: ( left ) {
          debugPrint("left $left");
          return Either.left(left);
        },
        right: ( right ) {
          debugPrint("right $right");
          return Either.right(true);
        }
    );
  }

}
final commentsListRepositoryImpl = CommentsListRepositoryImpl();