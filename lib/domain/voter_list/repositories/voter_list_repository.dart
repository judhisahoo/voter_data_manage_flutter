import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';

abstract class VoterListRepository {
  Future<Either<Failure, List<VoterData>>> getVoters({
    required int page,
    required int limit,
    required String sortBy,
    required String sortOrder,
    String? state,
    String? gender,
    String? name,
  });

  Future<Either<Failure, void>> disableVoter(String epicNo);
  Future<Either<Failure, void>> enableVoter(String epicNo);
  Future<Either<Failure, void>> deleteVoter(String epicNo);
}
