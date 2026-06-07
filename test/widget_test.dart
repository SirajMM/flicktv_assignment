import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:siraj_m_m/core/di/injection.dart';
import 'package:siraj_m_m/features/money/presentation/pages/money_page.dart';

void main() {
  testWidgets('sticky app bar title fades in as the user scrolls', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: MoneyPage(
          getMoneyFeatures: Injection.getMoneyFeatures,
          getConfettiBurst: Injection.getConfettiBurst,
        ),
      ),
    );
    // Run the post-frame callback and let the controller's delayed timer fire.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final titleFinder = find.byKey(const ValueKey('sticky_app_bar_title'));
    expect(titleFinder, findsOneWidget);

    Opacity titleOpacity = tester.widget<Opacity>(titleFinder);
    expect(titleOpacity.opacity, 0.0);

    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -120),
    );
    await tester.pump();

    titleOpacity = tester.widget<Opacity>(titleFinder);
    expect(titleOpacity.opacity, greaterThan(0.0));

    // Drain the remaining intro/confetti animations so no timers leak.
    await tester.pump(const Duration(seconds: 6));
  });
}
