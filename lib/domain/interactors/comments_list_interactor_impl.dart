
import 'package:bluster_mobile/core/network/dto/comments_list/comments_list_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/comments_list_repository_impl.dart';
import 'package:bluster_mobile/features/comments_list/domain/entity/comment_entity.dart';
import 'package:bluster_mobile/features/comments_list/domain/interactor/comments_list_interactor.dart';

class CommentsListInteractorImpl implements CommentsListInteractor{

  @override
  Future<Either<DataError, CommentsResponse>> getComments(int discussionId, int page, int countOnPage) async{
    return await commentsListRepositoryImpl.getComments(discussionId, page, countOnPage);
  }

  @override
  Future<Either<DataError, bool>> comment( CommentEntityRequest entity, int discussionId) async{
    return await commentsListRepositoryImpl.comment(entity, discussionId);
  }


}

final commentsListInteractorImpl = CommentsListInteractorImpl();