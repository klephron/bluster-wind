import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/create_post_service/create_post_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/data/mappers/create_post_mapper.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/features/create_post/domain/repository/create_post_repository.dart';


class CreatePostRepositoryImpl extends RepositoryRequest implements CreatePostRepository {
  final CreatePostApiService api = CreatePostApiService.create();

  @override
  Future<Either<DataError, bool>> createPost(CreatePostEntity entity) async{
    final response = await request(api.createPost(entity.toRequest().toJson()));
    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(true);
        });
  }
}

final createPostRepositoryImpl = CreatePostRepositoryImpl();