import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/domain/auth/usecases/update_profile.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_bloc.dart';
import 'package:voter_data_manage/presentation/profile/bloc/profile_event.dart';
import 'package:voter_data_manage/presentation/profile/bloc/profile_state.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final UpdateProfile updateProfile;
  final AuthBloc authBloc;

  ProfileBloc({required this.updateProfile, required this.authBloc})
      : super(ProfileInitial()) {
    on<UpdateProfileEvent>((event, emit) async {
      emit(ProfileUpdateLoading());
      final failureOrUser = await updateProfile(event.name);
      failureOrUser.fold(
        (failure) =>
            emit(const ProfileUpdateFailure('Failed to update profile.')),
        (user) {
          // Emit success with the new user object
          emit(ProfileUpdateSuccess(user));
        },
      );
    });
  }
}
