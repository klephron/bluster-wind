import 'package:bluster_mobile/core/network/api_service.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/features/create_post/domain/repository/create_post_repository.dart';
import 'package:chopper/chopper.dart';
import 'package:flutter/cupertino.dart';

class CreatePostRepositoryImpl implements CreatePostRepository {
  final ApiService api = ApiService.create();

  @override
  Future<Response> createPost(CreatePostEntity entity) async{
    final response = await api.createPost(entity);
    debugPrint("response = $response");
    return response.body;
  }
}

