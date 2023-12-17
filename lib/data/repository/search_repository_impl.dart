import 'package:bluster_mobile/core/network/dto/feed/feed_response.dart';
import 'package:bluster_mobile/core/network/dto/search/search_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/search_service/search_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/search/domain/repository/search_repository.dart';

class SearchRepositoryImpl extends RepositoryRequest
    implements SearchRepository {
  final SearchApiService api = SearchApiService.create();

  @override
  Future<Either<DataError, SearchResponse>> getDiscussionsByTag(String tagName,
      int page, int countOnPage) async {
    final response = await request(
        api.getDiscussionsByTag(tagName, countOnPage, page));

    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      return Either.right(SearchResponse.fromJson(right));
    });
  }
}

final searchRepositoryImpl = SearchRepositoryImpl();