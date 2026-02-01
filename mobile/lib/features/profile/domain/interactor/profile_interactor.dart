
import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/features/tags/domain/entity/tag_entity.dart';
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

  Future<Either<DataError, bool>> editProfile( EditProfileEntity entity );

  Future<Either<DataError, List<TagEntity> >> getAllTags();

  Future<Either<DataError, List<TagEntity> >> getFavoriteTags(int userId);

  Future<Either<DataError, bool>> addFavoriteTags(List<TagEntity> tags);

  Future<Either<DataError, bool>> deleteFavoriteTag(String title);
}