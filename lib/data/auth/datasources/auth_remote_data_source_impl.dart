import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:voter_data_manage/config.dart';
import 'package:voter_data_manage/core/errors/exceptions.dart';
import 'package:voter_data_manage/data/auth/datasources/auth_data_source.dart';
import 'package:voter_data_manage/data/auth/models/user_model.dart';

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

    if (kDebugMode) {
      print('Login Response Status Code: ${response.statusCode}');
      print('Login Response Body: ${response.body}');
    }

    if (response.statusCode == 201) {
      try {
        // Decode the top-level response
        final responseJson = json.decode(response.body);

        // Create a new, flat map that matches the UserModel
        final flatJson = {
          'id': responseJson['user']['id'],
          'name': responseJson['user']['name'],
          'email': responseJson['user']['email'],
          'role': responseJson['user']['role'],
          'accessToken': responseJson['access_token'],
        };

        // Parse the flat map
        return UserModel.fromJson(flatJson);
      } catch (e) {
        if (kDebugMode) {
          print('Error parsing user JSON: $e');
        }
        // Throw a server exception if parsing fails, as the data format is incorrect.
        throw ServerException();
      }
    } else {
      throw ServerException();
    }
  }
}
