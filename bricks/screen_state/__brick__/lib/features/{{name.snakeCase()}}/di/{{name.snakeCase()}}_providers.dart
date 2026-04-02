import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../presentation/{{name.snakeCase()}}_state.dart';
import '../presentation/providers/{{name.snakeCase()}}_notifier.dart';

final {{name.camelCase()}}NotifierProvider =
    NotifierProvider<{{name.pascalCase()}}Notifier, {{name.pascalCase()}}State>(
  {{name.pascalCase()}}Notifier.new,
);

