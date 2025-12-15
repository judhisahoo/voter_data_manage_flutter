import 'package:voter_data_manage/data/search/datasources/search_data_source.dart';
import 'package:voter_data_manage/data/search/models/voter_data_model.dart';

class SearchLocalDataSourceImpl implements SearchLocalDataSource {
  @override
  Future<void> saveVoterData(List<VoterDataModel> data) {
    // TODO: Implement local database saving (e.g., with sqflite)
    return Future.value();
  }

  @override
  Future<List<VoterDataModel>> searchVoter(List<String> searchTerms) {
    // TODO: Implement local database searching
    return Future.value([]);
  }
}
