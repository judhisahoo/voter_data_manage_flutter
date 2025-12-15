import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:voter_data_manage/config.dart';
import 'package:voter_data_manage/core/errors/exceptions.dart';
import 'package:voter_data_manage/data/auth/datasources/auth_data_source.dart';
import 'package:voter_data_manage/data/auth/models/user_model.dart';
import 'package:voter_data_manage/injection_container.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> login(String email, String password) async {
    final response = await client.post(
      Uri.parse('${AppConfig.apiBaseUrl}/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );

    if (response.statusCode == 201) {
      final responseJson = json.decode(response.body);
      final userJson = responseJson['user'];
      final flatJson = {
        'id': userJson['_id'],
        'name': userJson['name'],
        'email': userJson['email'],
        'role': userJson['role'],
        'accessToken': responseJson['access_token'],
      };
      return UserModel.fromJson(flatJson);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<UserModel> updateProfile(String name) async {
    final response = await client.put(
      Uri.parse('${AppConfig.apiBaseUrl}/users/profile'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name}),
    );

    if (response.statusCode == 200) {
      final responseJson = json.decode(response.body);
      final userJson = responseJson['user'];
      final flatJson = {
        'id': userJson['_id'],
        'name': userJson['name'],
        'email': userJson['email'],
        'role': userJson['role'],
        'accessToken': '', // The update response doesn't include a token
      };
      return UserModel.fromJson(flatJson);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> changePassword(
      String currentPassword, String newPassword) async {
    final response = await client.post(
      Uri.parse('${AppConfig.apiBaseUrl}/users/change-password'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw ServerException();
    }
  }
}
