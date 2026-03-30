import 'package:base_project/features/auth/domain/entities/auth_user.dart';

sealed class LoginUiState {
  const LoginUiState();
}

final class LoginUiIdle extends LoginUiState {
  const LoginUiIdle();
}

final class LoginUiLoading extends LoginUiState {
  const LoginUiLoading();
}

final class LoginUiError extends LoginUiState {
  const LoginUiError(this.message);
  final String message;
}

final class LoginUiSuccess extends LoginUiState {
  const LoginUiSuccess(this.user);
  final AuthUser user;
}
