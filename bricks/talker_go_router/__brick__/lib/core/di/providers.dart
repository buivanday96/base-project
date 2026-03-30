import 'package:{{package_name}}/core/logging/talker_singleton.dart';
import 'package:{{package_name}}/core/network/dio_factory.dart';
import 'package:{{package_name}}/core/router/app_router.dart';
import 'package:{{package_name}}/features/sample/presentation/providers/sample_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:talker/talker.dart';

// --- Core ---

/// [Talker] dùng chung (log, Dio, route observer, Riverpod observer).
final talkerProvider = Provider<Talker>((ref) => appTalker);

/// HTTP client — `ref.watch(dioProvider)`.
final dioProvider = Provider<Dio>((ref) => createConfiguredDio());

/// [GoRouter] — `ref.watch(appRouterProvider)`.
final appRouterProvider = Provider<GoRouter>((ref) {
  return createAppRouter(talker: appTalker);
});

// --- Features ---

/// Sample feature counter.
final sampleControllerProvider =
    NotifierProvider<SampleController, int>(SampleController.new);
