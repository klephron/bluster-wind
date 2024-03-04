import 'package:bluster_mobile/features/feed/domain/entity/feed_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class SearchInteractor {
  Future<Either<DataError, FeedEntity>> getDiscussionsByTag(
      String tag, int page, int countOnPage);
  // todo: все остальные поиски
}
