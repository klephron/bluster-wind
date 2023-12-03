import 'package:bluster_mobile/core/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/feed_repository_impl.dart';
import 'package:bluster_mobile/features/feed/domain/interactor/feed_interactor.dart';

class FeedInteractorImpl implements FeedInteractor {

  @override
  Future<Either<DataError, FeedResponse>> getHomeFeed( int page, int countOnPage ) async {
    return await feedRepositoryImpl.getHomeFeed(page, countOnPage);
  }

  @override
  Future<Either<DataError, FeedResponse>> getSubsFeed( int page, int countOnPage ) async {
    return await feedRepositoryImpl.getSubsFeed(page, countOnPage);
  }
}

final feedInteractorImpl = FeedInteractorImpl();