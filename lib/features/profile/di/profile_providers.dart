import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../presentation/profile_state.dart';
import '../presentation/providers/profile_notifier.dart';

final profileNotifierProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);

