class UserService {
  /// التحقق من صحة البريد الإلكتروني
  bool isValidEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return false;
    final regex = RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$');
    return regex.hasMatch(trimmed);
  }

  /// التحقق من كلمة المرور (6 أحرف على الأقل)
  bool isValidPassword(String password) {
    return password.length >= 6;
  }

  /// حساب المهام المكتملة
  int countCompletedTasks(List<bool> tasks) {
    return tasks.where((isCompleted) => isCompleted).length;
  }

  /// حساب المهام غير المكتملة
  int countIncompleteTasks(List<bool> tasks) {
    return tasks.where((isCompleted) => !isCompleted).length;
  }

  /// التأكد من أن عنوان المهمة ليس فارغاً أو مسافات فقط
  bool isValidTaskTitle(String title) {
    return title.trim().isNotEmpty;
  }
}
