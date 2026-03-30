import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:{{package_name}}/features/{{name.snakeCase()}}/domain/{{name.snakeCase()}}_data_result.dart';
import 'package:{{package_name}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}_entity.dart';
import 'package:{{package_name}}/features/{{name.snakeCase()}}/domain/repositories/i_{{name.snakeCase()}}_repository.dart';

import 'package:{{package_name}}/features/{{name.snakeCase()}}/di/{{name.snakeCase()}}_repository_provider.dart';

import '../{{name.snakeCase()}}_list_state.dart';

/// Quản lý danh sách có phân trang + CRUD (gọi [I{{name.pascalCase()}}Repository]).
class {{name.pascalCase()}}ListNotifier extends Notifier<{{name.pascalCase()}}ListState> {
  static const int _pageSize = {{name.pascalCase()}}ListState.pageSize;

  @override
  {{name.pascalCase()}}ListState build() {
    return const {{name.pascalCase()}}ListState();
  }

  I{{name.pascalCase()}}Repository get _repo =>
      ref.read({{name.camelCase()}}RepositoryProvider);

  Future<void> refresh() => loadFirstPage();

  Future<void> loadFirstPage() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
    );
    final result = await _repo.fetchPage(page: 1, pageSize: _pageSize);
    switch (result) {
      case DataOk(:final value):
        state = state.copyWith(
          items: value.items,
          currentPage: value.page,
          hasMore: value.hasMore,
          isLoading: false,
        );
      case DataFail(:final failure):
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore || state.isLoading) {
      return;
    }
    final nextPage = state.currentPage + 1;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    final result = await _repo.fetchPage(page: nextPage, pageSize: _pageSize);
    switch (result) {
      case DataOk(:final value):
        state = state.copyWith(
          items: [...state.items, ...value.items],
          currentPage: value.page,
          hasMore: value.hasMore,
          isLoadingMore: false,
        );
      case DataFail(:final failure):
        state = state.copyWith(
          isLoadingMore: false,
          errorMessage: failure.message,
        );
    }
  }

  Future<DataResult<{{name.pascalCase()}}Entity>> create(
    {{name.pascalCase()}}Entity entity,
  ) async {
    state = state.copyWith(isSaving: true, clearError: true);
    final result = await _repo.create(entity);
    switch (result) {
      case DataOk(:final value):
        state = state.copyWith(
          isSaving: false,
          items: [value, ...state.items],
        );
      case DataFail(:final failure):
        state = state.copyWith(
          isSaving: false,
          errorMessage: failure.message,
        );
    }
    return result;
  }

  Future<DataResult<{{name.pascalCase()}}Entity>> updateItem(
    String id,
    {{name.pascalCase()}}Entity entity,
  ) async {
    state = state.copyWith(isSaving: true, clearError: true);
    final result = await _repo.update(id, entity);
    switch (result) {
      case DataOk(:final value):
        final next = state.items
            .map((e) => e.id == id ? value : e)
            .toList();
        state = state.copyWith(isSaving: false, items: next);
      case DataFail(:final failure):
        state = state.copyWith(
          isSaving: false,
          errorMessage: failure.message,
        );
    }
    return result;
  }

  Future<DataResult<void>> deleteItem(String id) async {
    state = state.copyWith(isSaving: true, clearError: true);
    final result = await _repo.delete(id);
    if (result is DataOk<void>) {
      final next = state.items.where((e) => e.id != id).toList();
      state = state.copyWith(isSaving: false, items: next);
    } else if (result is DataFail<void>) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: result.failure.message,
      );
    }
    return result;
  }
}
