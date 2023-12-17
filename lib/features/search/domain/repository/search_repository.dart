import 'package:bluster_mobile/core/network/dto/search/search_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';

abstract class SearchRepository {
  Future<Either<DataError, SearchResponse>> getDiscussionsByTag(String tag,
      int page, int countOnPage);
  // todo: остальные поиски
}