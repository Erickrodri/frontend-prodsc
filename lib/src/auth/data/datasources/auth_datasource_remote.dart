import 'package:prodsc/core/network/client_service.dart';
import 'package:prodsc/src/auth/data/dtos/auth_response_dto.dart';

class AuthDataSourceRemote {
  final ClientService _client;

  AuthDataSourceRemote(this._client);

  Future<AuthResponseDto> login({
    required String username,
    required String password,
  }) async {
    final response = await _client.post(
      '/auth/login',
      data: {
        'username': username,
        'password': password,
      },
    );
    return AuthResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final response = await _client.post(
      '/auth/register',
      data: {
        'email': email,
        'password': password,
        'name': name,
      },
    );
    return response.data;
  }

  Future<void> logout() async {
    await _client.post('/auth/logout');
  }

  Future<Map<String, dynamic>> getCurrentUser() async {
    final response = await _client.get('/auth/me');
    return response.data;
  }
}
