import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String email, String password);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, User?>> getLoggedInUser();
  Future<Either<Failure, User>> updateProfile(String name);
  Future<Either<Failure, void>> changePassword(
      String currentPassword, String newPassword);
}
