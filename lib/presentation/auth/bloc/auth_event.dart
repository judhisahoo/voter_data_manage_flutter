import 'package:equatable/equatable.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  const LoginRequested({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class AppStarted extends AuthEvent {}

class LogoutRequested extends AuthEvent {}

// New event to signal that the user has been updated
class UserUpdated extends AuthEvent {
  final User user;

  const UserUpdated(this.user);

  @override
  List<Object> get props => [user];
}
