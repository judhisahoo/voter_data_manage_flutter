import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';
import 'package:voter_data_manage/domain/auth/repositories/auth_repository.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';

class GetLoggedInUser extends UseCase<User?, NoParams> {
  final AuthRepository repository;

  GetLoggedInUser(this.repository);

  @override
  Future<Either<Failure, User?>> call(NoParams params) async {
    return await repository.getLoggedInUser();
  }
}

class NoParams {
  const NoParams();
}
