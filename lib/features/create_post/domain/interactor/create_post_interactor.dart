
import 'package:bluster_mobile/features/tags/domain/entity/tag_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';

abstract class CreatePostInteractor{

  Future<Either<DataError, bool>> createPost( CreatePostEntity entity );

  Future<Either<DataError, List<TagEntity> >> getAllTags();

}