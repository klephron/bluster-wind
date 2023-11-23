import 'package:bluster_mobile/core/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/feed_service/feed_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/feed/domain/repository/feed_repository.dart';

class FeedRepositoryImpl extends RepositoryRequest implements FeedRepository {
  final FeedApiService api = FeedApiService.create();

  @override
  Future<Either<DataError, FeedResponse>> getHomeFeed(int page, int countOnPage) async {
    final response = await request(api.getHomeFeed(page, countOnPage));

    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      return Either.right(FeedResponse.fromJson(right));
    });
  }

  @override
  Future<Either<DataError, FeedResponse>> getSubsFeed(int page, int countOnPage) async {
    final response = await request(api.getSubsFeed(page, countOnPage));

    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      return Either.right(FeedResponse.fromJson(right));
    });
  }
}

final feedRepositoryImpl = FeedRepositoryImpl();