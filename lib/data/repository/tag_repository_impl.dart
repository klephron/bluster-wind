import 'dart:convert';

import 'package:bluster_mobile/data/mappers/tag_mapper.dart';
import 'package:bluster_mobile/features/tags/domain/entity/tag_entity.dart';
import 'package:bluster_mobile/network/dto/tag/tag_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/tag_service/tag_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/tags/domain/repository/tag_repository.dart';

class TagRepositoryImpl extends RepositoryRequest implements TagRepository {
  final TagApiService api = TagApiService.create();

  @override
  Future<Either<DataError, List<TagEntity>>> getAllTags() async {
    final response = await request(api.getAllTags());
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      final List<dynamic> jsonList = jsonDecode(right);
      final List<TagEntity> tagEntities = jsonList
          .map((json) => TagResponse.fromJson(json).toEntity())
          .toList();
      return Either.right(tagEntities);
    });
  }

  @override
  Future<Either<DataError, List<TagEntity>>> getFavoriteTags(int userId) async{
    final response = await request(api.getFavoriteTags(userId));
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      final List<dynamic> jsonList = jsonDecode(right);
      final List<TagEntity> tagEntities = jsonList
          .map((json) => TagResponse.fromJson(json).toEntity())
          .toList();
      return Either.right(tagEntities);
    });
  }

  @override
  Future<Either<DataError, bool>> addFavoriteTags(List<TagEntity> tags) async{
    final response = await request(api.addFavoriteTags(tags.map((tag) => tag.toRequest()).toList()));
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      return Either.right(true);
    });
  }

  @override
  Future<Either<DataError, bool>> deleteFavoriteTag(String title) async{
    final response = await request(api.deleteFavoriteTag(title));
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      return Either.right(true);
    });
  }
}

final tagRepositoryImpl = TagRepositoryImpl();
