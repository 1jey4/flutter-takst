import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_management_app/features/riverpod_tasks/providers/task_riverpod_provider.dart';

void main() {
  group('Lab 3&4 Assignment #1 - Riverpod Task Management Tests', () {
    test('Add, toggle complete, delete, error, and empty states work', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(riverpodTasksProvider.notifier);

      // الحالة الفارغة الابتدائية
      expect(container.read(riverpodTasksProvider).isEmpty, true);

      // رسالة خطأ عند محاولة إضافة مهمة بعنوان فارغ
      await notifier.addTask('   ');
      expect(
        container.read(riverpodTasksProvider).errorMessage,
        'لا يمكن ترك عنوان المهمة فارغاً',
      );

      // إضافة مهمة صالحة
      await notifier.addTask('تعلم Riverpod');
      var state = container.read(riverpodTasksProvider);
      expect(state.errorMessage, isNull);
      expect(state.tasks.length, 1);
      expect(state.tasks.first.title, 'تعلم Riverpod');
      expect(state.tasks.first.isCompleted, false);

      // تغيير حالة الإنجاز
      notifier.toggleCompleteTask(state.tasks.first.id);
      state = container.read(riverpodTasksProvider);
      expect(state.tasks.first.isCompleted, true);

      // حذف المهمة والعودة للحالة الفارغة
      notifier.deleteTask(state.tasks.first.id);
      state = container.read(riverpodTasksProvider);
      expect(state.isEmpty, true);
    });
  });
}
