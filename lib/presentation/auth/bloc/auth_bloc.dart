import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/domain/auth/usecases/get_logged_in_user.dart';
import 'package:voter_data_manage/domain/auth/usecases/login.dart';
import 'package:voter_data_manage/domain/auth/usecases/logout.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_event.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Login login;
  final GetLoggedInUser getLoggedInUser;
  final Logout logout;

  AuthBloc({
    required this.login,
    required this.getLoggedInUser,
    required this.logout,
  }) : super(AuthInitial()) {
    on<AppStarted>((event, emit) async {
      final failureOrUser = await getLoggedInUser(const NoParams());
      failureOrUser.fold(
        (failure) => emit(AuthUnauthenticated()),
        (user) {
          if (user != null) {
            emit(AuthAuthenticated(user: user));
          } else {
            emit(AuthUnauthenticated());
          }
        },
      );
    });

    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      final failureOrUser = await login(LoginParams(email: event.email, password: event.password));
      failureOrUser.fold(
        (failure) => emit(const AuthFailure(message: 'Login failed')),
        (user) => emit(AuthAuthenticated(user: user)),
      );
    });

    on<LogoutRequested>((event, emit) async {
      await logout(const NoParams());
      emit(AuthUnauthenticated());
    });

    // Listen for the new UserUpdated event
    on<UserUpdated>((event, emit) {
      emit(AuthAuthenticated(user: event.user));
    });
  }
}
