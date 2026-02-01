import 'package:bluster_mobile/data/mappers/feed_mapper.dart';
import 'package:bluster_mobile/features/feed/domain/entity/feed_entity.dart';
import 'package:bluster_mobile/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/feed_service/feed_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/feed/domain/repository/feed_repository.dart';

class FeedRepositoryImpl extends RepositoryRequest implements FeedRepository {
  final FeedApiService api = FeedApiService.create();

  @override
  Future<Either<DataError, FeedEntity>> getHomeFeed(int page, int countOnPage) async {
    final response = await request(api.getHomeFeed(page, countOnPage));

    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      return Either.right(FeedResponse.fromJson(right).toEntity());
    });
  }

  @override
  Future<Either<DataError, FeedEntity>> getSubsFeed(int page, int countOnPage) async {
    final response = await request(api.getSubsFeed(page, countOnPage));

    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      return Either.right(FeedResponse.fromJson(right).toEntity());
    });
  }
}

final feedRepositoryImpl = FeedRepositoryImpl();