import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/auth/repositories/auth_repository.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';

class ChangePassword extends UseCase<void, ChangePasswordParams> {
  final AuthRepository repository;

  ChangePassword(this.repository);

  @override
  Future<Either<Failure, void>> call(ChangePasswordParams params) async {
    return await repository.changePassword(
        params.currentPassword, params.newPassword);
  }
}

class ChangePasswordParams extends Equatable {
  final String currentPassword;
  final String newPassword;

  const ChangePasswordParams(
      {required this.currentPassword, required this.newPassword});

  @override
  List<Object?> get props => [currentPassword, newPassword];
}
