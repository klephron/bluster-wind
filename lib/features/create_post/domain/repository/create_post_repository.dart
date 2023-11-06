
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:chopper/chopper.dart';

abstract class CreatePostRepository{

  Future<Response> createPost( CreatePostEntity entity );

}