import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:{{package_name}}/core/di/core_providers.dart';
import 'package:{{package_name}}/features/{{name.snakeCase()}}/data/{{name.snakeCase()}}_remote_data_source.dart';
import 'package:{{package_name}}/features/{{name.snakeCase()}}/data/{{name.snakeCase()}}_repository_impl.dart';
import 'package:{{package_name}}/features/{{name.snakeCase()}}/domain/repositories/i_{{name.snakeCase()}}_repository.dart';

final {{name.camelCase()}}RepositoryProvider =
    Provider<I{{name.pascalCase()}}Repository>((ref) {
  return {{name.pascalCase()}}RepositoryImpl(
    {{name.pascalCase()}}RemoteDataSource(ref.watch(dioProvider)),
  );
});
