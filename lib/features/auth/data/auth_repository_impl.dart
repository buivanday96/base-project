import 'package:dio/dio.dart';

import 'package:base_project/core/api_errors/api_errors.dart';

import '../domain/auth_login_result.dart';
import '../domain/entities/auth_user.dart';
import '../domain/repositories/i_auth_repository.dart';
import 'auth_remote_data_source.dart';

class AuthRepositoryImpl implements IAuthRepository {
  AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Future<AuthLoginResult> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remote.login(email: email, password: password);
      final data = response.data;
      if (data == null) {
        return AuthLoginFailure(UnknownFailure('Empty response'));
      }
      final user = AuthUser.fromJson(data);
      if (user.accessToken.isEmpty) {
        return AuthLoginFailure(UnknownFailure('Missing access token'));
      }
      return AuthLoginSuccess(user);
    } on DioException catch (e) {
      return AuthLoginFailure(DioExceptionMapper.map(e));
    }
  }

  @override
  Future<void> logout({required String accessToken}) async {
    try {
      await _remote.logout(accessToken: accessToken);
    } on DioException catch (_) {
      // Session đã xóa ở tầng presentation; không ném lỗi ra UI.
    }
  }
}
