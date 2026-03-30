import 'package:dio/dio.dart';

import 'package:{{package_name}}/core/api_errors/api_errors.dart';

import '../domain/{{name.snakeCase()}}_data_result.dart';
import '../domain/entities/{{name.snakeCase()}}_entity.dart';
import '../domain/repositories/i_{{name.snakeCase()}}_repository.dart';
import '{{name.snakeCase()}}_remote_data_source.dart';

class {{name.pascalCase()}}RepositoryImpl implements I{{name.pascalCase()}}Repository {
  {{name.pascalCase()}}RepositoryImpl(this._remote);

  final {{name.pascalCase()}}RemoteDataSource _remote;

  @override
  Future<DataResult<PageResult<{{name.pascalCase()}}Entity>>> fetchPage({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await _remote.fetchPage(page: page, limit: pageSize);
      final data = response.data;
      if (data == null) {
        return const DataFail(UnknownFailure('Empty response'));
      }
      return DataOk(_parsePage(data, page, pageSize));
    } on DioException catch (e) {
      return DataFail(DioExceptionMapper.map(e));
    }
  }

  PageResult<{{name.pascalCase()}}Entity> _parsePage(
    Map<String, dynamic> data,
    int page,
    int pageSize,
  ) {
    final raw = data['data'] ?? data['items'] ?? data['results'] ?? [];
    final list = raw is List<dynamic> ? raw : <dynamic>[];
    final items = list
        .map(
          (dynamic e) => {{name.pascalCase()}}Entity.fromJson(
            e as Map<String, dynamic>,
          ),
        )
        .toList();
    final meta = data['meta'];
    bool hasMore;
    if (meta is Map<String, dynamic>) {
      final hm = meta['has_more'] ?? meta['hasMore'];
      if (hm is bool) {
        hasMore = hm;
      } else {
        hasMore = items.length >= pageSize;
      }
    } else {
      final hm = data['has_more'] ?? data['hasMore'];
      hasMore = hm is bool ? hm : items.length >= pageSize;
    }
    return PageResult<{{name.pascalCase()}}Entity>(
      items: items,
      page: page,
      hasMore: hasMore,
    );
  }

  @override
  Future<DataResult<{{name.pascalCase()}}Entity>> getById(String id) async {
    try {
      final response = await _remote.getById(id);
      final data = response.data;
      if (data == null) {
        return const DataFail(UnknownFailure('Empty response'));
      }
      return DataOk({{name.pascalCase()}}Entity.fromJson(data));
    } on DioException catch (e) {
      return DataFail(DioExceptionMapper.map(e));
    }
  }

  @override
  Future<DataResult<{{name.pascalCase()}}Entity>> create(
    {{name.pascalCase()}}Entity entity,
  ) async {
    try {
      final response = await _remote.create(entity.toJson());
      final data = response.data;
      if (data == null) {
        return const DataFail(UnknownFailure('Empty response'));
      }
      return DataOk({{name.pascalCase()}}Entity.fromJson(data));
    } on DioException catch (e) {
      return DataFail(DioExceptionMapper.map(e));
    }
  }

  @override
  Future<DataResult<{{name.pascalCase()}}Entity>> update(
    String id,
    {{name.pascalCase()}}Entity entity,
  ) async {
    try {
      final response = await _remote.update(id, entity.toJson());
      final data = response.data;
      if (data == null) {
        return const DataFail(UnknownFailure('Empty response'));
      }
      return DataOk({{name.pascalCase()}}Entity.fromJson(data));
    } on DioException catch (e) {
      return DataFail(DioExceptionMapper.map(e));
    }
  }

  @override
  Future<DataResult<void>> delete(String id) async {
    try {
      await _remote.delete(id);
      return const DataOk<void>(null);
    } on DioException catch (e) {
      return DataFail(DioExceptionMapper.map(e));
    }
  }
}
