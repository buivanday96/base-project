import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_project/core/di/core_providers.dart';
import 'package:base_project/features/product/data/product_remote_data_source.dart';
import 'package:base_project/features/product/data/product_repository_impl.dart';
import 'package:base_project/features/product/domain/repositories/i_product_repository.dart';

final productRepositoryProvider = Provider<IProductRepository>((ref) {
  return ProductRepositoryImpl(ProductRemoteDataSource(ref.watch(dioProvider)));
});
