import '../auth_login_result.dart';

/// Hợp đồng tầng domain cho đăng nhập / đăng xuất.
abstract interface class IAuthRepository {
  Future<AuthLoginResult> login({
    required String email,
    required String password,
  });

  /// Gọi API logout (nếu có token); lỗi mạng không throw — session xóa ở UI.
  Future<void> logout({required String accessToken});
}
