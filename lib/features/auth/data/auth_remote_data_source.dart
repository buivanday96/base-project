import 'package:dio/dio.dart';

/// Gọi HTTP auth. Base URL mặc định là placeholder — override bằng `--dart-define=AUTH_API_BASE=https://...`.
class AuthRemoteDataSource {
  AuthRemoteDataSource(this._dio);

  final Dio _dio;

  static String get _baseUrl => const String.fromEnvironment(
    'AUTH_API_BASE',
    defaultValue: 'https://example.com',
  );

  Future<Response<Map<String, dynamic>>> login({
    required String email,
    required String password,
  }) {
    return _dio.post<Map<String, dynamic>>(
      '$_baseUrl/auth/login',
      data: <String, dynamic>{'email': email, 'password': password},
    );
  }

  Future<void> logout({required String accessToken}) async {
    await _dio.post<dynamic>(
      '$_baseUrl/auth/logout',
      options: Options(
        headers: <String, dynamic>{'Authorization': 'Bearer $accessToken'},
      ),
    );
  }
}
