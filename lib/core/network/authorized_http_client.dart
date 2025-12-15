import 'package:http/http.dart' as http;
import 'package:voter_data_manage/data/auth/datasources/auth_data_source.dart';
import 'package:voter_data_manage/injection_container.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_bloc.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_event.dart';

class AuthorizedHttpClient extends http.BaseClient {
  final http.Client _inner;

  AuthorizedHttpClient(this._inner);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    // Get the user from local storage to access the token
    final user = await sl<AuthLocalDataSource>().getUser();

    // If the user and token exist, add the Authorization header
    if (user != null) {
      request.headers
          .putIfAbsent('Authorization', () => 'Bearer ${user.accessToken}');
    }

    final response = await _inner.send(request);

    if (response.statusCode == 401) {
      // If we get an unauthorized response, dispatch the logout event.
      sl<AuthBloc>().add(LogoutRequested());
    }

    return response;
  }
}
