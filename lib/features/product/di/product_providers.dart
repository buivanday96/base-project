import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_project/features/product/presentation/product_list_state.dart';
import 'package:base_project/features/product/presentation/providers/product_list_notifier.dart';

export 'product_repository_provider.dart';

final productListNotifierProvider =
    NotifierProvider<ProductListNotifier, ProductListState>(
      ProductListNotifier.new,
    );
