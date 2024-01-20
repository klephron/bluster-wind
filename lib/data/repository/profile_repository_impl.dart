import 'package:bluster_mobile/core/network/dto/profile/discussions_list_response.dart';
import 'package:bluster_mobile/core/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/profile_service/profile_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/data/mappers/profile_mapper.dart';
import 'package:bluster_mobile/features/profile/domain/entity/discussion_list_entity.dart';
import 'package:bluster_mobile/features/profile/domain/repository/profile_repository.dart';
import 'package:flutter/material.dart';

class ProfileRepositoryImpl extends RepositoryRequest
    implements ProfileRepository {
  final ProfileApiService api = ProfileApiService.create();

  @override
  Future<Either<DataError, ProfileResponse>> getProfile() async {
    final response = await request(api.getProfile());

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
    final response = await request(api.getProfileById(userId));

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
    final response = await request(api.followUser(followId));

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
    final response = await request(api.unfollowUser(followId));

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
    final response = await request(api.getDiscussions(userId, page, size));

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
}

final profileRepositoryImpl = ProfileRepositoryImpl();