import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

import '../logging/talker_singleton.dart';

/// Tạo [Dio] đã gắn timeout và [TalkerDioLogger]. Provider khai báo tại
/// [dependency_injection/providers.dart].
Dio createConfiguredDio() {
  final client = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
  client.interceptors.add(
    TalkerDioLogger(
      talker: appTalker,
      settings: const TalkerDioLoggerSettings(
        printRequestHeaders: true,
        printResponseHeaders: true,
      ),
    ),
  );
  return client;
}
