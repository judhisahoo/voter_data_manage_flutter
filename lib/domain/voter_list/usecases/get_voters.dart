import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart'; // Re-using UseCase
import 'package:voter_data_manage/domain/voter_list/repositories/voter_list_repository.dart';

class GetVoters extends UseCase<List<VoterData>, VoterListParams> {
  final VoterListRepository repository;

  GetVoters(this.repository);

  @override
  Future<Either<Failure, List<VoterData>>> call(VoterListParams params) async {
    return await repository.getVoters(
      page: params.page,
      limit: params.limit,
      sortBy: params.sortBy,
      sortOrder: params.sortOrder,
      state: params.state,
      gender: params.gender,
      name: params.name,
    );
  }
}

class VoterListParams extends Equatable {
  final int page;
  final int limit;
  final String sortBy;
  final String sortOrder;
  final String state;
  final String gender;
  final String name;

  const VoterListParams({
    required this.page,
    required this.limit,
    required this.sortBy,
    required this.sortOrder,
    this.state = '',
    this.gender = '',
    this.name = '',
  });

  @override
  List<Object?> get props => [page, limit, sortBy, sortOrder, state, gender, name];
}
