/// Typed API failures mapped from [DioException] via [DioExceptionMapper].
/// Repositories can return `Either<ApiFailure, T>` or fold in presentation.
sealed class ApiFailure implements Exception {
  const ApiFailure();

  String get message;

  @override
  String toString() => message;
}

final class NetworkFailure extends ApiFailure {
  const NetworkFailure([this._message = 'No internet connection']);

  final String _message;

  @override
  String get message => _message;
}

final class TimeoutFailure extends ApiFailure {
  const TimeoutFailure([this._message = 'Request timed out']);

  final String _message;

  @override
  String get message => _message;
}

final class BadCertificateFailure extends ApiFailure {
  const BadCertificateFailure([
    this._message = 'Invalid TLS certificate',
  ]);

  final String _message;

  @override
  String get message => _message;
}

final class UnauthorizedFailure extends ApiFailure {
  const UnauthorizedFailure([this._message = 'Unauthorized']);

  final String _message;

  @override
  String get message => _message;
}

final class ForbiddenFailure extends ApiFailure {
  const ForbiddenFailure([this._message = 'Forbidden']);

  final String _message;

  @override
  String get message => _message;
}

final class NotFoundFailure extends ApiFailure {
  const NotFoundFailure([this._message = 'Resource not found']);

  final String _message;

  @override
  String get message => _message;
}

final class RequestCancelledFailure extends ApiFailure {
  const RequestCancelledFailure([this._message = 'Request cancelled']);

  final String _message;

  @override
  String get message => _message;
}

final class ServerFailure extends ApiFailure {
  const ServerFailure(this.statusCode, [this._message = 'Server error']);

  final int statusCode;
  final String _message;

  @override
  String get message => '$_message (${statusCode.toString()})';
}

final class ClientFailure extends ApiFailure {
  const ClientFailure(this.statusCode, this._message);

  final int statusCode;
  final String _message;

  @override
  String get message => '$_message (${statusCode.toString()})';
}

final class UnknownFailure extends ApiFailure {
  const UnknownFailure(this._message);

  final String _message;

  @override
  String get message => _message;
}
