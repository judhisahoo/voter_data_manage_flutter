import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';
import 'package:voter_data_manage/domain/voter_list/repositories/voter_list_repository.dart';

class DisableVoter extends UseCase<void, String> {
  final VoterListRepository repository;

  DisableVoter(this.repository);

  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.disableVoter(params);
  }
}
