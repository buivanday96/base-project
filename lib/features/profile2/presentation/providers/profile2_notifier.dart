import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../profile2_state.dart';

class Profile2Notifier extends Notifier<Profile2State> {
  @override
  Profile2State build() => const Profile2Initial();

  Future<String> _loadData() async {
    // TODO: Replace with real repository/usecase call.
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return 'Hello from Profile2';
  }

  Future<void> load() async {
    state = const Profile2Loading();
    try {
      final data = await _loadData();
      state = Profile2Success(data);
    } catch (error) {
      state = Profile2Error(_mapError(error));
    }
  }

  Future<void> retry() => load();

  String _mapError(Object error) {
    // TODO: Map domain failures to a user-friendly message.
    return error is Exception ? error.toString() : 'Unknown error';
  }
}
