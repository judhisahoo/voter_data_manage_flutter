import 'package:voter_data_manage/data/search/models/voter_data_model.dart';

abstract class SearchCacheDataSource {
  Future<List<VoterDataModel>> searchVoter(List<String> searchTerms);
  Future<void> cacheVoterData(List<VoterDataModel> data);
}

abstract class SearchLocalDataSource {
  Future<List<VoterDataModel>> searchVoter(List<String> searchTerms);
  Future<void> saveVoterData(List<VoterDataModel> data);
}

abstract class SearchRemoteDataSource {
  Future<List<VoterDataModel>> searchVoter(List<String> searchTerms);
}
