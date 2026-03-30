import '../{{name.snakeCase()}}_data_result.dart';
import '../entities/{{name.snakeCase()}}_entity.dart';

abstract interface class I{{name.pascalCase()}}Repository {
  Future<DataResult<PageResult<{{name.pascalCase()}}Entity>>> fetchPage({
    required int page,
    int pageSize,
  });

  Future<DataResult<{{name.pascalCase()}}Entity>> getById(String id);

  Future<DataResult<{{name.pascalCase()}}Entity>> create(
    {{name.pascalCase()}}Entity entity,
  );

  Future<DataResult<{{name.pascalCase()}}Entity>> update(
    String id,
    {{name.pascalCase()}}Entity entity,
  );

  Future<DataResult<void>> delete(String id);
}
