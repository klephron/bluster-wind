import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/tag_service/tag_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/features/authorization/domain/repository/tag_repository.dart';

import '../../features/authorization/domain/entity/tag_entity.dart';

class TagRepositoryImpl extends RepositoryRequest implements TagRepository {
  final TagApiService api = TagApiService.create();

  @override
  Future<Either<DataError, List<TagEntity>>> getAll() async {
    final response = await request(api.getAllTags());
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      spStorage.setToken(right["token"]);
      return Either.right(List.empty());
    });
  }
}

final tagRepositoryImpl = TagRepositoryImpl();
