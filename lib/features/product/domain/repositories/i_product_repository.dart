import '../product_data_result.dart';
import '../entities/product_entity.dart';

abstract interface class IProductRepository {
  Future<DataResult<PageResult<ProductEntity>>> fetchPage({
    required int page,
    int pageSize,
  });

  Future<DataResult<ProductEntity>> getById(String id);

  Future<DataResult<ProductEntity>> create(ProductEntity entity);

  Future<DataResult<ProductEntity>> update(String id, ProductEntity entity);

  Future<DataResult<void>> delete(String id);
}
