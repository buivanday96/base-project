import 'dart:async';
import 'dart:typed_data';

import 'package:base_project/core/api_errors/api_errors.dart';
import 'package:dio/dio.dart';

/// Upload multipart cho ảnh/video/bytes với:
/// - retry (có backoff nhẹ)
/// - stream progress
/// - cancel qua [CancelToken]
final class UploadService {
  const UploadService(this._dio);

  factory UploadService.create({required Dio dio}) => UploadService(dio);

  final Dio _dio;

  static String get _baseUrl => const String.fromEnvironment(
        'upload_api_base',
        defaultValue: 'https://example.com',
      );

  Stream<UploadEvent<T>> uploadMultipartWithProgress<T>({
    required String endpointPath,
    required String fieldName,
    required Uint8List fileBytes,
    required String fileName,
    Map<String, dynamic> formFields = const {},
    required CancelToken cancelToken,
    Options? options,
    int maxRetries = 3,
    Duration retryBackoff = const Duration(milliseconds: 300),
  }) {
    late final StreamController<UploadEvent<T>> controller;
    controller = StreamController<UploadEvent<T>>(
      onListen: () async {
        try {
          for (var attempt = 1; attempt <= maxRetries; attempt++) {
            if (cancelToken.isCancelled) {
              // Nếu cancel ngay từ đầu.
              controller.add(
                UploadFailure<T>(
                  const RequestCancelledFailure(),
                ),
              );
              return;
            }

            controller.add(UploadProgress<T>(0.0, attempt));

            final formData = FormData.fromMap(
              <String, dynamic>{
                ...formFields,
                fieldName: MultipartFile.fromBytes(
                  fileBytes,
                  filename: fileName,
                ),
              },
            );

            final url = _joinBaseUrlAndPath(_baseUrl, endpointPath);

            try {
              final response = await _dio.post<dynamic>(
                url,
                data: formData,
                cancelToken: cancelToken,
                options: options,
                onSendProgress: (int sent, int total) {
                  final double progress =
                      total <= 0 ? 0.0 : sent / total;
                  final double clamped = progress < 0
                      ? 0.0
                      : progress > 1
                          ? 1.0
                          : progress;
                  if (!controller.isClosed) {
                    controller.add(UploadProgress<T>(clamped, attempt));
                  }
                },
              );

              final data = response.data;
              if (data == null) {
                controller.add(
                  UploadFailure<T>(const UnknownFailure('Empty response')),
                );
                return;
              }

              controller.add(UploadSuccess<T>(data as T));
              return;
            } on DioException catch (e) {
              final failure = DioExceptionMapper.map(e);

              if (failure is RequestCancelledFailure) {
                controller.add(UploadFailure<T>(failure));
                return;
              }

              final isLastAttempt = attempt == maxRetries;
              if (isLastAttempt) {
                controller.add(UploadFailure<T>(failure));
                return;
              }

              controller.add(
                UploadRetry<T>(
                  attempt: attempt + 1,
                  lastFailure: failure,
                ),
              );

              final backoffMs = retryBackoff.inMilliseconds * attempt;
              await Future<void>.delayed(Duration(milliseconds: backoffMs));
            }
          }
        } finally {
          await controller.close();
        }
      },
      onCancel: () {
        if (!cancelToken.isCancelled) {
          cancelToken.cancel();
        }
      },
    );

    return controller.stream;
  }

  String _joinBaseUrlAndPath(String baseUrl, String path) {
    final trimmedBase = baseUrl.endsWith('/') ? baseUrl : '$baseUrl/';
    final normalizedPath = path.startsWith('/') ? path.substring(1) : path;
    return '$trimmedBase$normalizedPath';
  }
}

sealed class UploadEvent<T> {
  const UploadEvent();
}

final class UploadProgress<T> extends UploadEvent<T> {
  const UploadProgress(this.progress, this.attempt);

  final double progress;
  final int attempt;
}

final class UploadRetry<T> extends UploadEvent<T> {
  const UploadRetry({
    required this.attempt,
    required this.lastFailure,
  });

  final int attempt;
  final ApiFailure lastFailure;
}

final class UploadSuccess<T> extends UploadEvent<T> {
  const UploadSuccess(this.data);

  final T data;
}

final class UploadFailure<T> extends UploadEvent<T> {
  const UploadFailure(this.failure);

  final ApiFailure failure;
}

