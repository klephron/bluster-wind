import 'package:bluster_mobile/core/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';

abstract class FeedInteractor {
  Future<Either<DataError, FeedResponse>> getHomeFeed( int page, int countOnPage );
  Future<Either<DataError, FeedResponse>> getSubsFeed( int page, int countOnPage );
}