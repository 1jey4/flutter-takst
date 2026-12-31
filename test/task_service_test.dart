import 'package:flutter_test/flutter_test.dart';
import 'package:task_management_app/core/utils/task_service.dart';

void main() {
  late TaskService service;

  setUp(() {
    service = TaskService();
  });

  group('Task Title Validation Tests', () {
    test('Valid task title returns true', () {
      expect(service.isValidTaskTitle('Learn Flutter'), true);
    });

    test('Empty task title returns false', () {
      expect(service.isValidTaskTitle(''), false);
    });

    test('Spaces only title returns false', () {
      expect(service.isValidTaskTitle('   '), false);
    });
  });

  group('Email & Password Validation Tests', () {
    test('Valid email returns true', () {
      expect(service.isValidEmail('student@example.com'), true);
    });

    test('Invalid email returns false', () {
      expect(service.isValidEmail('student-at-example'), false);
    });

    test('Password with 6 or more chars returns true', () {
      expect(service.isValidPassword('123456'), true);
    });

    test('Password with fewer than 6 chars returns false', () {
      expect(service.isValidPassword('12345'), false);
    });
  });

  group('Task Counting Tests', () {
    test('Count total tasks', () {
      final tasks = ['Learn Dart', 'Learn Flutter', 'Learn Drift'];
      expect(service.countTasks(tasks), 3);
    });

    test('All tasks completed', () {
      expect(service.countCompletedTasks([true, true, true]), 3);
      expect(service.countIncompleteTasks([true, true, true]), 0);
    });

    test('All tasks incomplete', () {
      expect(service.countCompletedTasks([false, false]), 0);
      expect(service.countIncompleteTasks([false, false]), 2);
    });

    test('Empty tasks list', () {
      expect(service.countCompletedTasks([]), 0);
      expect(service.countIncompleteTasks([]), 0);
    });
  });
}