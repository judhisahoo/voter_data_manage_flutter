import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/domain/auth/usecases/change_password.dart';
import 'package:voter_data_manage/presentation/change_password/bloc/change_password_event.dart';
import 'package:voter_data_manage/presentation/change_password/bloc/change_password_state.dart';

class ChangePasswordBloc
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  final ChangePassword changePassword;

  ChangePasswordBloc({required this.changePassword}) : super(ChangePasswordInitial()) {
    on<UpdatePasswordEvent>((event, emit) async {
      // Basic validation
      if (event.newPassword.length < 6) {
        emit(const ChangePasswordFailure(
            'New password must be at least 6 characters.'));
        return;
      }

      emit(ChangePasswordLoading());
      final failureOrSuccess = await changePassword(ChangePasswordParams(
        currentPassword: event.currentPassword,
        newPassword: event.newPassword,
      ));

      failureOrSuccess.fold(
        (failure) =>
            emit(const ChangePasswordFailure('Failed to change password.')),
        (_) => emit(ChangePasswordSuccess()),
      );
    });
  }
}
