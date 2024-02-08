import 'package:bluster_mobile/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class FeedRepository {
  Future<Either<DataError, FeedResponse>> getHomeFeed( int page, int countOnPage );
  Future<Either<DataError, FeedResponse>> getSubsFeed( int page, int countOnPage );
}