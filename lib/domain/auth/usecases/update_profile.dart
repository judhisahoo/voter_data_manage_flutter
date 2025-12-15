import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';
import 'package:voter_data_manage/domain/auth/repositories/auth_repository.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';

class UpdateProfile extends UseCase<User, String> {
  final AuthRepository repository;

  UpdateProfile(this.repository);

  @override
  Future<Either<Failure, User>> call(String params) async {
    return await repository.updateProfile(params);
  }
}
