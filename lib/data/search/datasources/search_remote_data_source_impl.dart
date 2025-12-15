import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:voter_data_manage/config.dart';
import 'package:voter_data_manage/core/errors/exceptions.dart';
import 'package:voter_data_manage/data/search/datasources/search_data_source.dart';
import 'package:voter_data_manage/data/search/models/voter_data_model.dart';

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final http.Client client;

  SearchRemoteDataSourceImpl({required this.client});

  @override
  Future<List<VoterDataModel>> searchVoter(List<String> searchTerms) async {
    final searchString = searchTerms.join(',');
    final url = Uri.parse('${AppConfig.apiBaseUrl}/voter-data/search');
    final headers = {'Content-Type': 'application/json'};
    final body = json.encode({'epicNumbers': searchString});

    if (kDebugMode) {
      print('--- API Request ---');
      print('Request URL: POST $url');
      print('Request Headers: $headers');
      print('Request Body: $body');
      print('-------------------');
    }

    final response = await client.post(
      url,
      headers: headers,
      body: body,
    );

    if (kDebugMode) {
      final prettyResponseBody = const JsonEncoder.withIndent('  ').convert(json.decode(response.body));
      print('--- API Response ---');
      print('Response Status Code: ${response.statusCode}');
      print('Response Headers: ${response.headers}');
      print('Response Body:\n$prettyResponseBody');
      print('--------------------');
    }

    if (response.statusCode == 200  ) {
      try {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => VoterDataModel.fromJson(json)).toList();
      } catch (e) {
        if (kDebugMode) {
          print('Error parsing search JSON: $e');
        }
        throw ServerException();
      }
    } else {
      throw ServerException();
    }
  }
}
