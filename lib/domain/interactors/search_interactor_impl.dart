import 'package:bluster_mobile/core/network/dto/search/search_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/search_repository_impl.dart';
import 'package:bluster_mobile/features/search/domain/interactor/search_interactor.dart';

class SearchInteractorImpl implements SearchInteractor {
  @override
  Future<Either<DataError, SearchResponse>> getDiscussionsByTag(
      String tagName, int page, int countOnPage) async {
    return await searchRepositoryImpl.getDiscussionsByTag(
        tagName, page, countOnPage);
  }
}

final searchInteractorImpl = SearchInteractorImpl();