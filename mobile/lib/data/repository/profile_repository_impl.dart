import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/network/dto/profile/discussions_list_response.dart';
import 'package:bluster_mobile/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/follow_service/follow_api_service.dart';
import 'package:bluster_mobile/network/services/profile_service/profile_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';
import 'package:bluster_mobile/data/mappers/profile_mapper.dart';
import 'package:bluster_mobile/features/profile/domain/entity/discussion_list_entity.dart';
import 'package:bluster_mobile/features/profile/domain/repository/profile_repository.dart';
import 'package:flutter/material.dart';

class ProfileRepositoryImpl extends RepositoryRequest
    implements ProfileRepository {
  final ProfileApiService profileApi = ProfileApiService.create();
  final FollowApiService followApi = FollowApiService.create();

  @override
  Future<Either<DataError, ProfileResponse>> getProfile() async {
    final response = await request(profileApi.getProfile());

    return response.when(
        left: (left) {
          debugPrint("left $left");
          return Either.left(left);
        },
        right: ( right) {
          debugPrint("right $right");
          return Either.right(ProfileResponse.fromJson(right));
        }
    );
  }

  @override
  Future<Either<DataError, ProfileResponse>> getProfileById(int userId) async {
    final response = await request(profileApi.getProfileById(userId));

    return response.when(
        left: (left){
          return Either.left(left);
        },
        right: (right) {
          return Either.right(ProfileResponse.fromJson(right));
        }
    );
  }

  @override
  Future<Either<DataError, bool>> followUser(int followId) async {
    final response = await request(followApi.followUser(followId));

    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(true);
        }
    );
  }

  @override
  Future<Either<DataError, bool>> unfollowUser(int followId) async {
    final response = await request(followApi.unfollowUser(followId));

    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(true);
        }
    );
  }

  @override
  Future<Either<DataError, DiscussionListEntity>> getDiscussions(int userId, int page, int size) async{
    final response = await request(profileApi.getDiscussions(userId, page, size));

    return response.when(
        left: (left) {
          debugPrint("left $left");
          return Either.left(left);
        },
        right: (right) {
          debugPrint("right $right");
          return Either.right(DiscussionsListResponse.fromJson(right).toEntity());
        }
    );
  }

  @override
  Future<Either<DataError, bool>> editProfile(EditProfileEntity entity) async{
    final response = await request(profileApi.editProfile(entity.toRequest().toJson()));

    return response.when(
        left: (left) {
          debugPrint("left $left");
          return Either.left(left);
        },
        right: (right) {
          debugPrint("right $right");
          return Either.right(true);
        }
    );
  }
}

final profileRepositoryImpl = ProfileRepositoryImpl();