import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voter_data_manage/core/network/authorized_http_client.dart';
import 'package:voter_data_manage/core/network/network_info.dart';
import 'package:voter_data_manage/data/auth/datasources/auth_data_source.dart';
import 'package:voter_data_manage/data/auth/datasources/auth_local_data_source_impl.dart';
import 'package:voter_data_manage/data/auth/datasources/auth_remote_data_source_impl.dart';
import 'package:voter_data_manage/data/auth/repositories/auth_repository_impl.dart';
import 'package:voter_data_manage/data/search/datasources/search_cache_data_source_impl.dart';
import 'package:voter_data_manage/data/search/datasources/search_data_source.dart';
import 'package:voter_data_manage/data/search/datasources/search_local_data_source_impl.dart';
import 'package:voter_data_manage/data/search/datasources/search_remote_data_source_impl.dart';
import 'package:voter_data_manage/data/search/repositories/search_repository_impl.dart';
import 'package:voter_data_manage/data/voter_list/datasources/voter_list_remote_data_source.dart';
import 'package:voter_data_manage/data/voter_list/datasources/voter_list_remote_data_source_impl.dart';
import 'package:voter_data_manage/data/voter_list/repositories/voter_list_repository_impl.dart';
import 'package:voter_data_manage/domain/auth/repositories/auth_repository.dart';
import 'package:voter_data_manage/domain/auth/usecases/change_password.dart';
import 'package:voter_data_manage/domain/auth/usecases/get_logged_in_user.dart';
import 'package:voter_data_manage/domain/auth/usecases/login.dart';
import 'package:voter_data_manage/domain/auth/usecases/logout.dart';
import 'package:voter_data_manage/domain/auth/usecases/update_profile.dart';
import 'package:voter_data_manage/domain/search/repositories/search_repository.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';
import 'package:voter_data_manage/domain/voter_list/repositories/voter_list_repository.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/delete_voter.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/disable_voter.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/enable_voter.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/get_voters.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_bloc.dart';
import 'package:voter_data_manage/presentation/change_password/bloc/change_password_bloc.dart';
import 'package:voter_data_manage/presentation/profile/bloc/profile_bloc.dart';
import 'package:voter_data_manage/presentation/search/bloc/search_bloc.dart';
import 'package:voter_data_manage/presentation/voter_list/bloc/voter_list_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Blocs
  sl.registerFactory(() => AuthBloc(login: sl(), getLoggedInUser: sl(), logout: sl()));
  sl.registerFactory(() => SearchBloc(searchVoter: sl()));
  sl.registerFactory(() => VoterListBloc(
        getVoters: sl(),
        disableVoter: sl(),
        enableVoter: sl(),
        deleteVoter: sl(),
      ));
  sl.registerFactory(() => ProfileBloc(updateProfile: sl(), authBloc: sl()));
  sl.registerFactory(() => ChangePasswordBloc(changePassword: sl()));

  // Use cases
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => GetLoggedInUser(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => UpdateProfile(sl()));
  sl.registerLazySingleton(() => ChangePassword(sl()));
  sl.registerLazySingleton(() => SearchVoter(sl()));
  sl.registerLazySingleton(() => GetVoters(sl()));
  sl.registerLazySingleton(() => DisableVoter(sl()));
  sl.registerLazySingleton(() => EnableVoter(sl()));
  sl.registerLazySingleton(() => DeleteVoter(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(
      cacheDataSource: sl(),
      localDataSource: sl(),
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton<VoterListRepository>(
    () => VoterListRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<SearchCacheDataSource>(
    () => SearchCacheDataSourceImpl(),
  );
  sl.registerLazySingleton<SearchLocalDataSource>(
    () => SearchLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<VoterListRemoteDataSource>(
    () => VoterListRemoteDataSourceImpl(client: sl()),
  );

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton<http.Client>(() => AuthorizedHttpClient(http.Client()));
  sl.registerLazySingleton(() => Connectivity());
}
