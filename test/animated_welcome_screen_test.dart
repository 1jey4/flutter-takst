import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_management_app/screens/animated_welcome_screen.dart';

void main() {
  group('Lab 7&8 Assignment #2 - AnimatedWelcomeScreen Tests', () {
    testWidgets('Renders Rotation, Fade, Slide transitions and replay button',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AnimatedWelcomeScreen(),
        ),
      );

      final bodyFinder = find.byType(SafeArea);
      expect(
        find.descendant(
          of: bodyFinder,
          matching: find.byType(RotationTransition),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: bodyFinder,
          matching: find.byType(FadeTransition),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: bodyFinder,
          matching: find.byType(SlideTransition),
        ),
        findsOneWidget,
      );
      expect(find.text('مرحباً بك في تطبيق إدارة المهام'), findsOneWidget);
      expect(find.byKey(const Key('replay_animations_button')), findsOneWidget);

      await tester.pumpAndSettle();

      // إعادة تشغيل الحركات بدون أي خطأ
      await tester.tap(find.byKey(const Key('replay_animations_button')));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.text('ابدأ الآن'), findsOneWidget);
    });
  });
}
