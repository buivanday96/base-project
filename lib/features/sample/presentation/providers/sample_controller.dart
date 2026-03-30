import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Presentation state for Sample (Riverpod, không codegen).
/// Provider: [sampleControllerProvider] trong `core/dependency_injection/providers.dart`.
class SampleController extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state++;
}
