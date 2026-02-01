
import 'package:bluster_mobile/common/post_card/domain/entity/report_discussion_entity.dart';
import 'package:bluster_mobile/common/post_card/domain/interactor/post_card_interactor.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/reaction_enum.dart';
import 'package:bluster_mobile/data/repository/post_card_repository_impl.dart';
import 'package:bluster_mobile/network/dto/reaction/reaction_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

class PostCardInteractorImpl implements PostCardInteractor{
  @override
  Future<Either<DataError, bool>> followUser(int followId) async{
    return await postCardRepositoryImpl.followUser(followId);
  }

  @override
  Future<Either<DataError, bool>> unfollowUser(int followId) async{
    return await postCardRepositoryImpl.unfollowUser(followId);
  }

  @override
  Future<Either<DataError, ReactionResponse>> reactDiscussion(int discussionId, ReactionEnum reaction) async{
    return await postCardRepositoryImpl.reactDiscussion(discussionId, reaction);
  }

  @override
  Future<Either<DataError, bool>> reportDiscussion(int discussionId, ReportDiscussionEntity entity) async{
    return await postCardRepositoryImpl.reportDiscussion(discussionId, entity);
  }
}
final postCardInteractorImpl = PostCardInteractorImpl();