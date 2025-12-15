import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';
import 'package:voter_data_manage/domain/search/repositories/search_repository.dart';

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class SearchVoter extends UseCase<List<VoterData>, Params> {
  final SearchRepository repository;

  SearchVoter(this.repository);

  @override
  Future<Either<Failure, List<VoterData>>> call(Params params) async {
    return await repository.searchVoter(params.searchTerms);
  }
}

class Params extends Equatable {
  final List<String> searchTerms;

  const Params({required this.searchTerms});

  @override
  List<Object?> get props => [searchTerms];
}
