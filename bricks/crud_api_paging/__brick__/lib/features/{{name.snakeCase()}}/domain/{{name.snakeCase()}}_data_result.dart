import 'package:{{package_name}}/core/api_errors/api_errors.dart';

/// Kết quả call repository (thành công / [ApiFailure]).
sealed class DataResult<T> {
  const DataResult();
}

final class DataOk<T> extends DataResult<T> {
  const DataOk(this.value);
  final T value;
}

final class DataFail<T> extends DataResult<T> {
  const DataFail(this.failure);
  final ApiFailure failure;
}

/// Một trang dữ liệu (phân trang).
class PageResult<T> {
  const PageResult({
    required this.items,
    required this.page,
    required this.hasMore,
  });

  final List<T> items;
  final int page;
  final bool hasMore;
}
