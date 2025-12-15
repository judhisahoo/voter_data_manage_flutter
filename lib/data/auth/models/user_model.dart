import 'package:json_annotation/json_annotation.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends User {
  final String accessToken;

  const UserModel({
    required String id,
    required String name,
    required String email,
    required UserRole role,
    required this.accessToken,
  }) : super(id: id, name: name, email: email, role: role);

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
