
import 'package:bluster_mobile/data/repository/post_card_repository_impl.dart';
import 'package:bluster_mobile/domain/entity/report/report_discussion_entity.dart';
import 'package:bluster_mobile/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/profile_repository_impl.dart';
import 'package:bluster_mobile/features/profile/domain/entity/discussion_list_entity.dart';
import 'package:bluster_mobile/features/profile/domain/interactor/profile_interactor.dart';

class ProfileInteractorImpl implements ProfileInteractor{
  @override
  Future<Either<DataError, ProfileResponse>> getProfile() async{
    return await profileRepositoryImpl.getProfile();
  }

  @override
  Future<Either<DataError, ProfileResponse>> getProfileById(int userId) async{
    return await profileRepositoryImpl.getProfileById(userId);
  }

  @override
  Future<Either<DataError, bool>> followUser(int followId) async{
    return await profileRepositoryImpl.followUser(followId);
  }

  @override
  Future<Either<DataError, bool>> unfollowUser(int followId) async{
    return await profileRepositoryImpl.unfollowUser(followId);
  }

  @override
  Future<Either<DataError, DiscussionListEntity>> getDiscussions(int userId, int page, int size) async{
    return await profileRepositoryImpl.getDiscussions(userId, page, size);
  }

  @override
  Future<Either<DataError, bool>> reactDiscussion(int discussionId, String reaction) async{
    return await postCardRepositoryImpl.reactDiscussion(discussionId, reaction);
  }

  @override
  Future<Either<DataError, bool>> reportDiscussion(int discussionId, ReportDiscussionEntity entity) async{
    return await postCardRepositoryImpl.reportDiscussion(discussionId, entity);
  }
}

final profileInteractorImpl = ProfileInteractorImpl();