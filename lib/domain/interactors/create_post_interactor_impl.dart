
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/create_post_repository_impl.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:bluster_mobile/features/create_post/domain/interactor/create_post_interactor.dart';
import 'package:chopper/chopper.dart';

class CreatePostInteractorImpl implements CreatePostInteractor{

  @override
  Future<Either<DataError, bool>> createPost(CreatePostEntity entity) async {
    return await createPostRepositoryImpl.createPost(entity);
  }
}

final createPostInteractorImpl = CreatePostInteractorImpl();