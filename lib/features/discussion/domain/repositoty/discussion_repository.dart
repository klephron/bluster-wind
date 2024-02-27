
import 'package:bluster_mobile/features/discussion/domain/entity/discussion_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class DiscussionRepository{
  Future<Either<DataError, DiscussionEntity>> getDiscussionById(int discussionId);
}