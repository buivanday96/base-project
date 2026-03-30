import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:{{package_name}}/features/{{name.snakeCase()}}/presentation/{{name.snakeCase()}}_list_state.dart';
import 'package:{{package_name}}/features/{{name.snakeCase()}}/presentation/providers/{{name.snakeCase()}}_list_notifier.dart';

export '{{name.snakeCase()}}_repository_provider.dart';

final {{name.camelCase()}}ListNotifierProvider =
    NotifierProvider<{{name.pascalCase()}}ListNotifier, {{name.pascalCase()}}ListState>(
  {{name.pascalCase()}}ListNotifier.new,
);
