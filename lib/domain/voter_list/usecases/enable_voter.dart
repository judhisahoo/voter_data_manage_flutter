import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';
import 'package:voter_data_manage/domain/voter_list/repositories/voter_list_repository.dart';

class EnableVoter extends UseCase<void, String> {
  final VoterListRepository repository;

  EnableVoter(this.repository);

  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.enableVoter(params);
  }
}
