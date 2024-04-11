import 'package:bluster_mobile/features/tags/domain/entity/tag_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/tag_service/tag_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/tags/domain/repository/tag_repository.dart';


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
      return Either.right(right);
    });
  }
}

final tagRepositoryImpl = TagRepositoryImpl();
