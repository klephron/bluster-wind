
import 'package:bluster_mobile/data/repository/tag_repository_impl.dart';
import 'package:bluster_mobile/features/tags/domain/entity/tag_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/create_post_repository_impl.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/features/create_post/domain/interactor/create_post_interactor.dart';

class CreatePostInteractorImpl implements CreatePostInteractor{

  @override
  Future<Either<DataError, bool>> createPost(CreatePostEntity entity) async {
    return await createPostRepositoryImpl.createPost(entity);
  }

  @override
  Future<Either<DataError, List<TagEntity>>> getAllTags() async{
    return await tagRepositoryImpl.getAllTags();
  }
}

final createPostInteractorImpl = CreatePostInteractorImpl();