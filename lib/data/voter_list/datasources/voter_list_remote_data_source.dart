import 'package:voter_data_manage/data/search/models/voter_data_model.dart';

abstract class VoterListRemoteDataSource {
  Future<List<VoterDataModel>> getVoters({
    required int page,
    required int limit,
    required String sortBy,
    required String sortOrder,
    String? state,
    String? gender,
    String? name,
  });

  Future<void> disableVoter(String epicNo);
  Future<void> enableVoter(String epicNo);
  Future<void> deleteVoter(String epicNo);
}
