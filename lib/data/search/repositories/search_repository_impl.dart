import 'package:dartz/dartz.dart';
import 'package:voter_data_manage/core/errors/exceptions.dart';
import 'package:voter_data_manage/core/errors/failures.dart';
import 'package:voter_data_manage/core/network/network_info.dart';
import 'package:voter_data_manage/data/search/datasources/search_data_source.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';
import 'package:voter_data_manage/domain/search/repositories/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchCacheDataSource cacheDataSource;
  final SearchLocalDataSource localDataSource;
  final SearchRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  SearchRepositoryImpl({
    required this.cacheDataSource,
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<VoterData>>> searchVoter(
      List<String> searchTerms) async {
    try {
      final cachedData = await cacheDataSource.searchVoter(searchTerms);
      if (cachedData.isNotEmpty) {
        return Right(cachedData);
      }
    } catch (e) {
      // Log the error
    }

    try {
      final localData = await localDataSource.searchVoter(searchTerms);
      if (localData.isNotEmpty) {
        await cacheDataSource.cacheVoterData(localData);
        return Right(localData);
      }
    } catch (e) {
      // Log the error
    }

    if (await networkInfo.isConnected) {
      try {
        final remoteData = await remoteDataSource.searchVoter(searchTerms);
        await localDataSource.saveVoterData(remoteData);
        await cacheDataSource.cacheVoterData(remoteData);
        return Right(remoteData);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
        return Left(ServerFailure());
    }
  }
}

class ServerFailure extends Failure {
  @override
  List<Object?> get props => [];
}
