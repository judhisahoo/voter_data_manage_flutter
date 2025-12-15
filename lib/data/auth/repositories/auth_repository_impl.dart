import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/exceptions.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/core/network/network_info.dart';
import 'package:voter_data_manage/data/auth/datasources/auth_data_source.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';
import 'package:voter_data_manage/domain/auth/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteUser = await remoteDataSource.login(email, password);
        await localDataSource.saveUser(remoteUser);
        return Right(remoteUser);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, User?>> getLoggedInUser() async {
    try {
      final localUser = await localDataSource.getUser();
      return Right(localUser);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.deleteUser();
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
