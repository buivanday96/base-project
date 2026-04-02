# base_project

Dự án Flutter mẫu với **Riverpod** (khai báo provider thủ công, **không** dùng `riverpod_generator` / `build_runner`), **[Mason](https://pub.dev/packages/mason)** bricks, **[Dio](https://pub.dev/packages/dio)**, **[Talker](https://pub.dev/packages/talker)**, và **[go_router](https://pub.dev/packages/go_router)**.

## Yêu cầu

- Flutter SDK tương thích `pubspec.yaml` (Dart `^3.11.4`)
- (Tùy chọn) [Mason CLI](https://pub.dev/packages/mason_cli) để sinh code từ brick

## Cài đặt nhanh

```bash
flutter pub get
```

Chạy phân tích:

```bash
flutter analyze
```

## Riverpod (không codegen)

Dự án dùng **`flutter_riverpod`** với `Provider`, `NotifierProvider`, v.v. — **không** có `@riverpod`, `part '*.g.dart'`, hay `build_runner` cho Riverpod.

### Dependency injection (`lib/core/di/`)

Toàn bộ **khai báo provider** nằm tập trung trong:

- `lib/core/di/core_providers.dart` — `talkerProvider`, `dioProvider`, `appRouterProvider`
- `lib/core/di/providers.dart` — export core + feature (`auth`, `sample`, …)
- `import 'package:base_project/core/di/dependency_injection.dart';` re-export `providers.dart`

Class **Notifier** / logic vẫn đặt trong feature (ví dụ `lib/features/.../sample_controller.dart`); chỉ **provider** (`final ...Provider =`) được gom ở `providers.dart`.

**Dio** không tạo trong provider trực tiếp: dùng `createConfiguredDio()` trong `lib/core/network/dio_factory.dart`.

## Mason — bricks trong repo

Bricks được khai báo trong `mason.yaml`. Sau khi clone, cài CLI (một lần) và tải brick:

```bash
dart pub global activate mason_cli
mason get
```

> Thư mục cache `.mason/` không commit; có thể commit `mason-lock.json` (theo [tài liệu mason_cli](https://pub.dev/packages/mason_cli)).

### 1. `riverpod_feature`

Sinh một feature dưới `lib/features/<tên>/` (domain entity + `AutoDisposeNotifier` + `ConsumerWidget`), **không** cần codegen.

```bash
mason make riverpod_feature
# hoặc truyền tên ngay:
mason make riverpod_feature --name ten_feature
```

### 2. `dio_api_errors`

Sinh lớp **`ApiFailure`** (sealed) và **`DioExceptionMapper`** để map [`DioException`](https://pub.dev/packages/dio) → lỗi tập trung (dùng trong tầng data / repository).

```bash
mason make dio_api_errors -o . --on-conflict overwrite
```

**Cách dùng trong code:** trong repository (hoặc data source), bắt `DioException` và map:

```dart
import 'package:base_project/core/api_errors/api_errors.dart';

try {
  final response = await dio.get<dynamic>('/path');
  // ...
} on DioException catch (e) {
  final failure = DioExceptionMapper.map(e);
  // Trả Left(failure) hoặc hiển thị failure.message cho UI
}
```

### 3. `talker_go_router`

Sinh **Talker** (singleton), **Dio** có [Talker Dio Logger](https://pub.dev/packages/talker_dio_logger), **GoRouter** với [TalkerRouteObserver](https://pub.dev/packages/talker_flutter), provider Riverpod, và mẫu `main.dart` dùng [Talker Riverpod Logger](https://pub.dev/packages/talker_riverpod_logger).

```bash
mason make talker_go_router --package_name base_project -o . --on-conflict overwrite
```

- `package_name` phải trùng `name:` trong `pubspec.yaml` (import `package:<tên>/...`).

### 4. `crud_api_paging`

Sinh feature **CRUD + danh sách phân trang** (Dio, [`ApiFailure`](lib/core/api_errors/), `DataResult` / `PageResult`, repository + remote datasource, `Notifier` list state với `loadFirstPage` / `loadMore` / `refresh` / `create` / `updateItem` / `deleteItem`).

```bash
mason make crud_api_paging \
  --name product \
  --package_name base_project \
  --rest_path products \
  -o . --on-conflict overwrite
```

- `name`: snake_case (vd `product` → `ProductEntity`, `product_list_notifier`).
- `rest_path`: segment URL collection (vd `products` → `GET .../products?page=&limit=`).
- Base URL API: `--dart-define=<name>_api_base=https://api.example.com` (vd `product_api_base`).

**Sau khi sinh:** thêm vào `lib/core/di/providers.dart`:

```dart
export 'package:base_project/features/<name>/di/<name>_providers.dart';
```

Chỉnh `fromJson` / query trong datasource cho đúng contract API thật; nếu nhiều feature dùng brick, cân nhắc gom `DataResult`/`PageResult` ra `lib/core/` để tránh trùng tên class.

Trong app đã tích hợp:

- Đường dẫn route: xem `lib/core/router/app_route_paths.dart` (`AppRoutePaths.home`, `AppRoutePaths.sample`).
- **Dio** inject qua Riverpod: `ref.watch(dioProvider)` (`lib/core/di/core_providers.dart`, factory `lib/core/network/dio_factory.dart`).
- Log HTTP: interceptor Talker trên cùng instance `appTalker` trong `lib/core/logging/talker_singleton.dart`.

### 5. `screen_state`

Sinh một screen mẫu với các state `Loading`, `Success`, `Error` và nút xử lý (retry). Có thể bật thêm:
- `refresh()` (tùy chọn bằng flag `with_refresh`)
- Hiển thị `Error` như `SnackBar` (tùy chọn bằng flag `error_as_snackbar`)

```bash
mason make screen_state \
  --name profile \
  --package_name base_project \
  -o . --on-conflict overwrite
```

Sau khi sinh, page sẽ nằm tại `lib/features/<name>/presentation/pages/<name>_page.dart`. Nếu muốn import provider từ `lib/core/di/dependency_injection.dart`, hãy thêm export vào `lib/core/di/providers.dart`:
```dart
export 'package:base_project/features/<name>/di/<name>_providers.dart';
```

Convention của brick này:
- `NotifierProvider` được khai báo trong `lib/features/<name>/di/<name>_providers.dart`.
- Class `Notifier` nằm trong `lib/features/<name>/presentation/providers/<name>_notifier.dart`.

## Gợi ý luồng làm việc

1. `mason get` sau khi pull (đồng bộ brick).
2. `mason make <brick>` khi cần scaffold mới.
3. `flutter analyze` trước khi commit.

## Tài liệu tham khảo

- [flutter_riverpod](https://pub.dev/packages/flutter_riverpod)
- [Mason](https://pub.dev/packages/mason) / [mason_cli](https://pub.dev/packages/mason_cli)
- [Dio](https://pub.dev/packages/dio)
- [Talker](https://pub.dev/packages/talker)
- [go_router](https://pub.dev/packages/go_router)
