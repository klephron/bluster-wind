
import 'package:bluster_mobile/data/repository/discussion_repository_impl.dart';
import 'package:bluster_mobile/data/repository/voting_repository_impl.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/discussion_entity.dart';
import 'package:bluster_mobile/features/discussion/domain/interactor/discussion_interactor.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

class DiscussionInteractorImpl implements DiscussionInteractor{
  @override
  Future<Either<DataError, DiscussionEntity>> getDiscussionById(int discussionId) async{
    return await discussionRepositoryImpl.getDiscussionById(discussionId);
  }

  @override
  Future<Either<DataError, bool>> voteInPoll(int pollId, int pollOptionId) async{
    return await votingRepositoryImpl.voteInPoll(pollId, pollOptionId);
  }
}

final discussionInteractorImpl = DiscussionInteractorImpl();