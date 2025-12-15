import 'package:voter_data_manage/data/search/datasources/search_data_source.dart';
import 'package:voter_data_manage/data/search/models/voter_data_model.dart';

class SearchCacheDataSourceImpl implements SearchCacheDataSource {
  final Map<String, List<VoterDataModel>> _cache = {};

  @override
  Future<void> cacheVoterData(List<VoterDataModel> data) {
    // For simplicity, caching by the first search term
    // In a real app, you might have a more sophisticated caching strategy
    if (data.isNotEmpty) {
      _cache[data.first.name] = data;
    }
    return Future.value();
  }

  @override
  Future<List<VoterDataModel>> searchVoter(List<String> searchTerms) {
    // For simplicity, checking cache by the first search term
    if (searchTerms.isNotEmpty && _cache.containsKey(searchTerms.first)) {
      return Future.value(_cache[searchTerms.first]!);
    }
    return Future.value([]);
  }
}
