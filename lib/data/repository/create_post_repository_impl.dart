import 'package:bluster_mobile/core/network/services/create_post_api_service.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/features/create_post/domain/repository/create_post_repository.dart';
import 'package:chopper/chopper.dart';

class CreatePostRepositoryImpl implements CreatePostRepository {
  final CreatePostApiService api = CreatePostApiService.create();

  @override
  Future<Response> createPost(CreatePostEntity entity) async{
    final response = await api.createPost(entity.toJson());
    return response;
  }
}

final createPostRepositoryImpl = CreatePostRepositoryImpl();
