import 'package:bluster_mobile/data/repository/search_repository_impl.dart';
import 'package:bluster_mobile/features/search/domain/interactor/search_interactor.dart';
import 'package:bluster_mobile/network/dto/search/search_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

class SearchInteractorImpl implements SearchInteractor {
  @override
  Future<Either<DataError, SearchResponse>> getDiscussionsByTag(
      String tagName, int page, int countOnPage) async {
    return await searchRepositoryImpl.getDiscussionsByTag(
        tagName, page, countOnPage);
  }
}

final searchInteractorImpl = SearchInteractorImpl();