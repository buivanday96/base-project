import 'package:dio/dio.dart';

import 'package:base_project/core/api_errors/api_errors.dart';

import '../domain/product_data_result.dart';
import '../domain/entities/product_entity.dart';
import '../domain/repositories/i_product_repository.dart';
import 'product_remote_data_source.dart';

class ProductRepositoryImpl implements IProductRepository {
  ProductRepositoryImpl(this._remote);

  final ProductRemoteDataSource _remote;

  @override
  Future<DataResult<PageResult<ProductEntity>>> fetchPage({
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

  PageResult<ProductEntity> _parsePage(
    Map<String, dynamic> data,
    int page,
    int pageSize,
  ) {
    final raw = data['data'] ?? data['items'] ?? data['results'] ?? [];
    final list = raw is List<dynamic> ? raw : <dynamic>[];
    final items = list
        .map((dynamic e) => ProductEntity.fromJson(e as Map<String, dynamic>))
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
    return PageResult<ProductEntity>(
      items: items,
      page: page,
      hasMore: hasMore,
    );
  }

  @override
  Future<DataResult<ProductEntity>> getById(String id) async {
    try {
      final response = await _remote.getById(id);
      final data = response.data;
      if (data == null) {
        return const DataFail(UnknownFailure('Empty response'));
      }
      return DataOk(ProductEntity.fromJson(data));
    } on DioException catch (e) {
      return DataFail(DioExceptionMapper.map(e));
    }
  }

  @override
  Future<DataResult<ProductEntity>> create(ProductEntity entity) async {
    try {
      final response = await _remote.create(entity.toJson());
      final data = response.data;
      if (data == null) {
        return const DataFail(UnknownFailure('Empty response'));
      }
      return DataOk(ProductEntity.fromJson(data));
    } on DioException catch (e) {
      return DataFail(DioExceptionMapper.map(e));
    }
  }

  @override
  Future<DataResult<ProductEntity>> update(
    String id,
    ProductEntity entity,
  ) async {
    try {
      final response = await _remote.update(id, entity.toJson());
      final data = response.data;
      if (data == null) {
        return const DataFail(UnknownFailure('Empty response'));
      }
      return DataOk(ProductEntity.fromJson(data));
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
