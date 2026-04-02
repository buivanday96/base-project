import 'package:base_project/features/profile/di/profile_providers.dart';
import 'package:base_project/features/profile/presentation/pages/profile_page.dart';
import 'package:base_project/features/profile/presentation/profile_state.dart';
import 'package:base_project/features/profile/presentation/providers/profile_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfilePage', () {
    testWidgets(
      'should show initial state when notifier is initial',
      (tester) async {
        // Arrange
        final notifier = _InitialProfileNotifier();
        final robot = _ProfilePageRobot(tester);

        // Act
        await robot.pumpScreen(notifier);

        // Assert
        robot.expectNoDataVisible();
        robot.expectLoadVisible();
      },
    );

    testWidgets(
      'should show success state when notifier has mock data',
      (tester) async {
        // Arrange
        final notifier = _SuccessProfileNotifier();
        final robot = _ProfilePageRobot(tester);

        // Act
        await robot.pumpScreen(notifier);

        // Assert
        robot.expectTextVisible('Mock profile data');
        robot.expectReloadVisible();
      },
    );

    testWidgets(
      'should show error state when notifier returns error',
      (tester) async {
        // Arrange
        final notifier = _ErrorProfileNotifier();
        final robot = _ProfilePageRobot(tester);

        // Act
        await robot.pumpScreen(notifier);

        // Assert
        robot.expectTextVisible('Mock profile error');
        robot.expectRetryVisible();
      },
    );
  });
}

class _ProfilePageRobot {
  const _ProfilePageRobot(this.tester);

  final WidgetTester tester;

  Future<void> pumpScreen(ProfileNotifier notifier) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          profileNotifierProvider.overrideWith(() => notifier),
        ],
        child: const MaterialApp(
          home: ProfilePage(),
        ),
      ),
    );
    await tester.pump();
  }

  void expectNoDataVisible() {
    expect(find.text('No data yet'), findsOneWidget);
  }

  void expectLoadVisible() {
    expect(find.text('Load'), findsOneWidget);
  }

  void expectReloadVisible() {
    expect(find.text('Reload'), findsOneWidget);
  }

  void expectRetryVisible() {
    expect(find.text('Retry'), findsOneWidget);
  }

  void expectTextVisible(String value) {
    expect(find.text(value), findsOneWidget);
  }
}

class _InitialProfileNotifier extends ProfileNotifier {
  @override
  ProfileState build() => const ProfileInitial();
}

class _SuccessProfileNotifier extends ProfileNotifier {
  @override
  ProfileState build() => const ProfileSuccess('Mock profile data');
}

class _ErrorProfileNotifier extends ProfileNotifier {
  @override
  ProfileState build() => const ProfileError('Mock profile error');
}
