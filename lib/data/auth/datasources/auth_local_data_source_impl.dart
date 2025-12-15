import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voter_data_manage/data/auth/datasources/auth_data_source.dart';
import 'package:voter_data_manage/data/auth/models/user_model.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> deleteUser() {
    return sharedPreferences.remove('user');
  }

  @override
  Future<UserModel?> getUser() {
    final jsonString = sharedPreferences.getString('user');
    if (jsonString != null) {
      return Future.value(UserModel.fromJson(json.decode(jsonString)));
    } else {
      return Future.value(null);
    }
  }

  @override
  Future<void> saveUser(UserModel user) {
    return sharedPreferences.setString('user', json.encode(user.toJson()));
  }
}
