import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/exceptions.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/core/network/network_info.dart';
import 'package:voter_data_manage/data/voter_list/datasources/voter_list_remote_data_source.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';
import 'package:voter_data_manage/domain/voter_list/repositories/voter_list_repository.dart';

class VoterListRepositoryImpl implements VoterListRepository {
  final VoterListRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  VoterListRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<VoterData>>> getVoters({
    required int page,
    required int limit,
    required String sortBy,
    required String sortOrder,
    String? state,
    String? gender,
    String? name,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteVoters = await remoteDataSource.getVoters(
          page: page,
          limit: limit,
          sortBy: sortBy,
          sortOrder: sortOrder,
          state: state,
          gender: gender,
          name: name,
        );
        return Right(remoteVoters);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> disableVoter(String epicNo) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.disableVoter(epicNo);
        return const Right(null);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> enableVoter(String epicNo) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.enableVoter(epicNo);
        return const Right(null);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteVoter(String epicNo) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteVoter(epicNo);
        return const Right(null);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(ServerFailure());
    }
  }
}
