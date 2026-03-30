import '../domain/entities/{{name.snakeCase()}}_entity.dart';

class {{name.pascalCase()}}ListState {
  const {{name.pascalCase()}}ListState({
    this.items = const [],
    this.currentPage = 0,
    this.hasMore = true,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.isSaving = false,
    this.errorMessage,
  });

  final List<{{name.pascalCase()}}Entity> items;
  final int currentPage;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isSaving;
  final String? errorMessage;

  static const int pageSize = 20;

  {{name.pascalCase()}}ListState copyWith({
    List<{{name.pascalCase()}}Entity>? items,
    int? currentPage,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
  }) {
    return {{name.pascalCase()}}ListState(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
