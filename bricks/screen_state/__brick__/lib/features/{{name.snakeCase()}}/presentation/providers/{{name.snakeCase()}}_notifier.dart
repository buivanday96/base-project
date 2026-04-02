import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../{{name.snakeCase()}}_state.dart';

class {{name.pascalCase()}}Notifier
    extends Notifier<{{name.pascalCase()}}State> {
  @override
  {{name.pascalCase()}}State build() => const {{name.pascalCase()}}Initial();

  Future<String> _loadData() async {
    // TODO: Replace with real repository/usecase call.
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return 'Hello from {{name.pascalCase()}}';
  }

  Future<void> load() async {
    state = const {{name.pascalCase()}}Loading();
    try {
      final data = await _loadData();
      state = {{name.pascalCase()}}Success(data);
    } catch (error) {
      state = {{name.pascalCase()}}Error(_mapError(error));
    }
  }

  Future<void> retry() => load();

  {{#with_refresh}}
  Future<void> refresh() => load();
  {{/with_refresh}}

  String _mapError(Object error) {
    // TODO: Map domain failures to a user-friendly message.
    return error is Exception ? error.toString() : 'Unknown error';
  }
}

