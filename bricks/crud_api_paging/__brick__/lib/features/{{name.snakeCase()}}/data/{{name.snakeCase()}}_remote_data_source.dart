import 'package:dio/dio.dart';

/// Gọi HTTP. Base URL: `--dart-define={{name.snakeCase()}}_api_base=https://...`.
class {{name.pascalCase()}}RemoteDataSource {
  {{name.pascalCase()}}RemoteDataSource(this._dio);

  final Dio _dio;

  static String get _baseUrl => const String.fromEnvironment(
        '{{name.snakeCase()}}_api_base',
        defaultValue: 'https://example.com',
      );

  static String get _collection => '{{rest_path}}';

  Future<Response<Map<String, dynamic>>> fetchPage({
    required int page,
    required int limit,
  }) {
    return _dio.get<Map<String, dynamic>>(
      '$_baseUrl/$_collection',
      queryParameters: <String, dynamic>{
        'page': page,
        'limit': limit,
      },
    );
  }

  Future<Response<Map<String, dynamic>>> getById(String id) {
    return _dio.get<Map<String, dynamic>>('$_baseUrl/$_collection/$id');
  }

  Future<Response<Map<String, dynamic>>> create(
    Map<String, dynamic> body,
  ) {
    return _dio.post<Map<String, dynamic>>(
      '$_baseUrl/$_collection',
      data: body,
    );
  }

  Future<Response<Map<String, dynamic>>> update(
    String id,
    Map<String, dynamic> body,
  ) {
    return _dio.put<Map<String, dynamic>>(
      '$_baseUrl/$_collection/$id',
      data: body,
    );
  }

  Future<void> delete(String id) async {
    await _dio.delete<void>('$_baseUrl/$_collection/$id');
  }
}
