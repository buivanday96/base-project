import 'package:base_project/features/sample/presentation/providers/sample_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'core_providers.dart';
export 'package:base_project/features/auth/di/auth_providers.dart';
export 'feature_providers.dart';

// --- Features (không thuộc module auth/core thuần) ---

/// Sample feature counter.
final sampleControllerProvider = NotifierProvider<SampleController, int>(
  SampleController.new,
);
