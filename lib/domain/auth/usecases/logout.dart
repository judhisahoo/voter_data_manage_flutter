import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/auth/repositories/auth_repository.dart';
import 'package:voter_data_manage/domain/auth/usecases/get_logged_in_user.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';

class Logout extends UseCase<void, NoParams> {
  final AuthRepository repository;

  Logout(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.logout();
  }
}
