import 'package:flutter_test/flutter_test.dart';
import 'package:task_management_app/services/user_service.dart';

void main() {
  late UserService userService;

  setUp(() {
    userService = UserService();
  });

  group('Email Validation Tests', () {
    test('Valid email returns true', () {
      expect(userService.isValidEmail('student@example.com'), true);
    });

    test('Invalid email returns false', () {
      expect(userService.isValidEmail('invalid-email'), false);
      expect(userService.isValidEmail('user@'), false);
      expect(userService.isValidEmail(''), false);
    });
  });

  group('Password Validation Tests', () {
    test('Password with fewer than 6 characters returns false', () {
      expect(userService.isValidPassword('12345'), false);
      expect(userService.isValidPassword(''), false);
    });

    test('Password with 6 or more characters returns true', () {
      expect(userService.isValidPassword('123456'), true);
      expect(userService.isValidPassword('strongPass123'), true);
    });
  });

  group('Task Completion Counting Tests', () {
    test('List of tasks all completed', () {
      final tasks = [true, true, true];
      expect(userService.countCompletedTasks(tasks), 3);
      expect(userService.countIncompleteTasks(tasks), 0);
    });

    test('List of tasks all incomplete', () {
      final tasks = [false, false, false, false];
      expect(userService.countCompletedTasks(tasks), 0);
      expect(userService.countIncompleteTasks(tasks), 4);
    });

    test('Mixed list of tasks', () {
      final tasks = [true, false, true, false, true];
      expect(userService.countCompletedTasks(tasks), 3);
      expect(userService.countIncompleteTasks(tasks), 2);
    });

    test('Empty tasks list returns 0 for both', () {
      expect(userService.countCompletedTasks([]), 0);
      expect(userService.countIncompleteTasks([]), 0);
    });
  });

  group('Task Title Validation Tests', () {
    test('Valid task title returns true', () {
      expect(userService.isValidTaskTitle('Study Flutter'), true);
    });

    test('Empty task title returns false', () {
      expect(userService.isValidTaskTitle(''), false);
    });

    test('Spaces only title returns false', () {
      expect(userService.isValidTaskTitle('     '), false);
    });
  });
}
