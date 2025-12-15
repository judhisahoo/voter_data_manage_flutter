import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class UpdateProfileEvent extends ProfileEvent {
  final String name;

  const UpdateProfileEvent(this.name);

  @override
  List<Object> get props => [name];
}
