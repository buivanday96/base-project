import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Presentation state for {{name.pascalCase()}} (Riverpod, không codegen).
/// Để gom provider vào `lib/core/dependency_injection/providers.dart`, xóa `final` bên dưới
/// và khai báo tại đó (import class này).
class {{name.pascalCase()}}Controller extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state++;
}

final {{name.camelCase()}}ControllerProvider =
    NotifierProvider<{{name.pascalCase()}}Controller, int>(
  {{name.pascalCase()}}Controller.new,
);
