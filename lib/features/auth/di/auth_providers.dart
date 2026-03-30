import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_project/core/di/core_providers.dart';
import 'package:base_project/features/auth/data/auth_remote_data_source.dart';
import 'package:base_project/features/auth/data/auth_repository_impl.dart';
import 'package:base_project/features/auth/domain/auth_login_result.dart';
import 'package:base_project/features/auth/domain/entities/auth_user.dart';
import 'package:base_project/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:base_project/features/auth/presentation/login_ui_state.dart';

/// Repository auth — dùng [dioProvider].
final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return AuthRepositoryImpl(AuthRemoteDataSource(ref.watch(dioProvider)));
});

/// Phiên đăng nhập toàn app (user + token).
class AuthSessionNotifier extends Notifier<AuthUser?> {
  @override
  AuthUser? build() => null;

  void setUser(AuthUser? user) => state = user;

  Future<void> logout() async {
    final user = state;
    state = null;
    if (user != null) {
      await ref
          .read(authRepositoryProvider)
          .logout(accessToken: user.accessToken);
    }
  }
}

/// UI đăng nhập (idle / loading / lỗi / thành công).
class LoginController extends Notifier<LoginUiState> {
  @override
  LoginUiState build() => const LoginUiIdle();

  Future<void> submit(String email, String password) async {
    state = const LoginUiLoading();
    final result = await ref
        .read(authRepositoryProvider)
        .login(email: email, password: password);
    switch (result) {
      case AuthLoginSuccess(:final user):
        ref.read(authSessionProvider.notifier).setUser(user);
        state = LoginUiSuccess(user);
      case AuthLoginFailure(:final failure):
        state = LoginUiError(failure.message);
    }
  }
}

final authSessionProvider = NotifierProvider<AuthSessionNotifier, AuthUser?>(
  AuthSessionNotifier.new,
);

final loginControllerProvider = NotifierProvider<LoginController, LoginUiState>(
  LoginController.new,
);
