import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';

import '../entity/tag_entity.dart';

abstract class TagRepository {
  Future<Either<DataError, List<TagEntity> >> getAll ();
}

