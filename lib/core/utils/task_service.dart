class TaskService {
  // التحقق من أن عنوان المهمة ليس فارغاً أو مسافات فقط
  bool isValidTaskTitle(String title) {
    return title.trim().isNotEmpty;
  }

  // التحقق من صحة البريد الإلكتروني
  bool isValidEmail(String email) {
    final trimmed = email.trim();
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(trimmed);
  }

  // التحقق من كلمة المرور (6 أحرف على الأقل)
  bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // حساب العدد الإجمالي للمهام
  int countTasks(List<String> tasks) {
    return tasks.length;
  }

  // حساب عدد المهام المكتملة
  int countCompletedTasks(List<bool> statuses) {
    return statuses.where((status) => status == true).length;
  }

  // حساب عدد المهام غير المكتملة
  int countIncompleteTasks(List<bool> statuses) {
    return statuses.where((status) => status == false).length;
  }
}