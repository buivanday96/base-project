import 'package:base_project/core/api_errors/api_errors.dart';

import 'entities/auth_user.dart';

sealed class AuthLoginResult {
  const AuthLoginResult();
}

final class AuthLoginSuccess extends AuthLoginResult {
  const AuthLoginSuccess(this.user);
  final AuthUser user;
}

final class AuthLoginFailure extends AuthLoginResult {
  const AuthLoginFailure(this.failure);
  final ApiFailure failure;
}
