import 'package:dio/dio.dart';

import 'api_failure.dart';

/// Maps [DioException] to [ApiFailure] for consistent handling outside infrastructure.
class DioExceptionMapper {
  const DioExceptionMapper._();

  static ApiFailure map(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure();
      case DioExceptionType.badCertificate:
        return const BadCertificateFailure();
      case DioExceptionType.badResponse:
        return _mapResponse(exception.response);
      case DioExceptionType.cancel:
        return const RequestCancelledFailure();
      case DioExceptionType.connectionError:
        return NetworkFailure(exception.message ?? 'Connection error');
      case DioExceptionType.unknown:
        return UnknownFailure(exception.message ?? 'Unknown error');
    }
  }

  static ApiFailure _mapResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode ?? 0;
    if (statusCode == 401) {
      return const UnauthorizedFailure();
    }
    if (statusCode == 403) {
      return const ForbiddenFailure();
    }
    if (statusCode == 404) {
      return const NotFoundFailure();
    }
    if (statusCode >= 500) {
      return ServerFailure(statusCode, _extractMessage(response));
    }
    return ClientFailure(statusCode, _extractMessage(response));
  }

  static String _extractMessage(Response<dynamic>? response) {
    final data = response?.data;
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'];
      if (message is String) {
        return message;
      }
    }
    if (data is String) {
      return data;
    }
    return 'Request failed';
  }
}
