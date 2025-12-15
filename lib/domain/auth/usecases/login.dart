import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';
import 'package:voter_data_manage/domain/auth/repositories/auth_repository.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';

class Login extends UseCase<User, LoginParams> {
  final AuthRepository repository;

  Login(this.repository);

  @override
  Future<Either<Failure, User>> call(LoginParams params) async {
    return await repository.login(params.email, params.password);
  }
}

class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
