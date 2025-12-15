import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';

abstract class SearchRepository {
  Future<Either<Failure, List<VoterData>>> searchVoter(List<String> searchTerms);
}
