import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_management_app/screens/task_screen.dart';

void main() {
  group('Lab 9&10 Assignment #1 - Widget Tests', () {
    // المهمة الأولى: اختبار ظهور الشاشة
    testWidgets('Task 1: Screen renders title, input field, and Add Task button',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TaskScreen(),
        ),
      );

      expect(find.text('إدارة المهام'), findsOneWidget);
      expect(find.byKey(const Key('task_input')), findsOneWidget);
      expect(find.text('إضافة مهمة'), findsOneWidget);
      expect(find.byKey(const Key('add_button')), findsOneWidget);
    });

    // المهمة الثانية: اختبار إضافة مهمة
    testWidgets('Task 2: Adding a task displays it in the list',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TaskScreen(),
        ),
      );

      await tester.enterText(
        find.byKey(const Key('task_input')),
        'دراسة فلاتر',
      );

      await tester.tap(
        find.byKey(const Key('add_button')),
      );

      await tester.pump();

      expect(find.text('دراسة فلاتر'), findsOneWidget);
    });

    // اختبار إضافي: عدم إضافة مهمة فارغة
    testWidgets('Empty task should not be added', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TaskScreen(),
        ),
      );

      await tester.tap(find.byKey(const Key('add_button')));
      await tester.pump();

      expect(find.byKey(const Key('empty_tasks_text')), findsOneWidget);
      expect(find.text('دراسة فلاتر'), findsNothing);
    });
  });
}
