
import 'package:bluster_mobile/data/mappers/discussion_mapper.dart';
import 'package:bluster_mobile/features/discussion/domain/entity/discussion_entity.dart';
import 'package:bluster_mobile/features/discussion/domain/repositoty/discussion_repository.dart';
import 'package:bluster_mobile/network/dto/discussion/discussion_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/discussion_service/discussion_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';
import 'package:flutter/material.dart';

class DiscussionRepositoryImpl extends RepositoryRequest implements DiscussionRepository{
  final DiscussionApiService api = DiscussionApiService.create();

  @override
  Future<Either<DataError, DiscussionEntity>> getDiscussionById(int discussionId) async{
    final response = await request(api.getDiscussionById(discussionId));

    return response.when(
        left: ( left ) {
          debugPrint("left $left");
          return Either.left(left);
        },
        right: ( right ) {
          debugPrint("right $right");
          return Either.right(DiscussionResponse.fromJson(right).toEntity());
        }
    );
  }

}

final discussionRepositoryImpl = DiscussionRepositoryImpl();