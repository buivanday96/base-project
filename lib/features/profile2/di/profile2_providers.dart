import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../presentation/profile2_state.dart';
import '../presentation/providers/profile2_notifier.dart';

final profile2NotifierProvider =
    NotifierProvider<Profile2Notifier, Profile2State>(
  Profile2Notifier.new,
);

