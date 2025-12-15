import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:voter_data_manage/config.dart';
import 'package:voter_data_manage/core/errors/exceptions.dart';
import 'package:voter_data_manage/data/search/models/voter_data_model.dart';
import 'package:voter_data_manage/data/voter_list/datasources/voter_list_remote_data_source.dart';

class VoterListRemoteDataSourceImpl implements VoterListRemoteDataSource {
  final http.Client client;

  VoterListRemoteDataSourceImpl({required this.client});

  @override
  Future<List<VoterDataModel>> getVoters({
    required int page,
    required int limit,
    required String sortBy,
    required String sortOrder,
    String? state,
    String? gender,
    String? name,
  }) async {
    final queryParameters = {
      'page': page.toString(),
      'limit': limit.toString(),
      'sortBy': sortBy,
      'sortOrder': sortOrder,
    };
    if (state != null && state.isNotEmpty) queryParameters['state'] = state;
    if (gender != null && gender.isNotEmpty) queryParameters['gender'] = gender;
    if (name != null && name.isNotEmpty) queryParameters['name'] = name;

    final url = Uri.parse('${AppConfig.apiBaseUrl}/voter-data').replace(queryParameters: queryParameters);

    final response = await client.get(url, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) { // As requested by user
      final Map<String, dynamic> responseJson = json.decode(response.body);
      final List<dynamic> jsonList = responseJson['data'];
      return jsonList.map((json) => VoterDataModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> disableVoter(String epicNo) async {
    final url = Uri.parse('${AppConfig.apiBaseUrl}/voter-data/disable/$epicNo');
    final body = json.encode({'epic_no': epicNo});
    final response = await client.post(url, headers: {'Content-Type': 'application/json'}, body: body);

    if (kDebugMode) {
      print('--- Disable Voter API Request ---');
      print('Request URL: POST $url');
      print('Request Body: $body');
      print('Request Headers: ${response.request?.headers}');
      print('--- Disable Voter API Response ---');
      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print('---------------------------');
    }

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw ServerException();
    }
  }

  @override
  Future<void> enableVoter(String epicNo) async {
    final url = Uri.parse('${AppConfig.apiBaseUrl}/voter-data/enable/$epicNo');
    final body = json.encode({'epic_no': epicNo});
    final response = await client.post(url, headers: {'Content-Type': 'application/json'}, body: body);

    if (kDebugMode) {
      print('--- Enable Voter API Request ---');
      print('Request URL: POST $url');
      print('Request Body: $body');
      print('Request Headers: ${response.request?.headers}');
      print('--- Enable Voter API Response ---');
      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print('---------------------------');
    }

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw ServerException();
    }
  }

  @override
  Future<void> deleteVoter(String epicNo) async {
    final url = Uri.parse('${AppConfig.apiBaseUrl}/voter-data/$epicNo');
    final body = json.encode({'epic_no': epicNo});
    final response = await client.delete(url, headers: {'Content-Type': 'application/json'}, body: body);

     if (kDebugMode) {
      print('--- Delete Voter API Request ---');
      print('Request URL: DELETE $url');
      print('Request Body: $body');
      print('Request Headers: ${response.request?.headers}');
      print('--- Delete Voter API Response ---');
      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print('---------------------------');
    }

    // A successful DELETE can return 200 OK or 204 No Content
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw ServerException();
    }
  }
}
