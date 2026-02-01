
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';

abstract class CreatePostRepository{

  Future<Either<DataError, bool>> createPost( CreatePostEntity entity );

}
