import 'package:bluster_mobile/features/feed/domain/entity/feed_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class FeedRepository {
  Future<Either<DataError, FeedEntity>> getHomeFeed( int page, int countOnPage );
  Future<Either<DataError, FeedEntity>> getSubsFeed( int page, int countOnPage );
}