import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:task_management_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // المهمة الثالثة: اختبار رحلة المستخدم
  testWidgets('Task 3: Complete user journey - open tasks screen and add task',
      (tester) async {
    // تشغيل التطبيق
    app.main();
    await tester.pumpAndSettle();

    // فتح شاشة المهام
    final openTasksButton = find.byKey(const Key('open_task_screen_btn'));
    await tester.scrollUntilVisible(openTasksButton, 200);
    await tester.tap(openTasksButton);
    await tester.pumpAndSettle();

    // التأكد من ظهور شاشة المهام
    expect(find.text('إدارة المهام'), findsOneWidget);

    // إضافة مهمة
    await tester.enterText(
      find.byKey(const Key('task_input')),
      'إكمال مشروع فلاتر',
    );
    await tester.tap(find.byKey(const Key('add_button')));
    await tester.pumpAndSettle();

    // التأكد من ظهور المهمة في القائمة
    expect(find.text('إكمال مشروع فلاتر'), findsOneWidget);
  });
}
