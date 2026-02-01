import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

import '../entity/tag_entity.dart';

abstract class TagRepository {
  Future<Either<DataError, List<TagEntity> >> getAllTags();

  Future<Either<DataError, List<TagEntity> >> getFavoriteTags(int userId);

  Future<Either<DataError, bool>> addFavoriteTags(List<TagEntity> tags);

  Future<Either<DataError, bool>> deleteFavoriteTag(String title);
}

