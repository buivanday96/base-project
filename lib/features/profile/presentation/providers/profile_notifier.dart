import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../profile_state.dart';

class ProfileNotifier extends Notifier<ProfileState> {
  @override
  ProfileState build() => const ProfileInitial();

  Future<String> _loadData() async {
    // TODO: Replace with real repository/usecase call.
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return 'Hello from Profile';
  }

  Future<void> load() async {
    state = const ProfileLoading();
    try {
      final data = await _loadData();
      state = ProfileSuccess(data);
    } catch (error) {
      state = ProfileError(_mapError(error));
    }
  }

  Future<void> retry() => load();

  String _mapError(Object error) {
    // TODO: Map domain failures to a user-friendly message.
    return error is Exception ? error.toString() : 'Unknown error';
  }
}
