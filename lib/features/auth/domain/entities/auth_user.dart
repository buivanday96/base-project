/// User sau khi đăng nhập (token + thông tin tối thiểu).
class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.accessToken,
  });

  final String id;
  final String email;
  final String accessToken;

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    final user = json['user'];
    if (user is Map<String, dynamic>) {
      return AuthUser(
        id: user['id']?.toString() ?? '',
        email: user['email'] as String? ?? '',
        accessToken:
            json['access_token'] as String? ?? json['token'] as String? ?? '',
      );
    }
    return AuthUser(
      id: json['id']?.toString() ?? '',
      email: json['email'] as String? ?? '',
      accessToken:
          json['access_token'] as String? ?? json['token'] as String? ?? '',
    );
  }
}
