import '../../domain/entities/task_entity.dart';

abstract class TaskEvent {}

class LoadTasksEvent extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final String title;
  AddTaskEvent(this.title);
}

class ToggleTaskEvent extends TaskEvent {
  final int id;
  final bool isCompleted;
  ToggleTaskEvent({required this.id, required this.isCompleted});
}

class DeleteTaskEvent extends TaskEvent {
  final int id;
  DeleteTaskEvent(this.id);
}

// أحداث داخلية لتحديث الحالة عند تغيّر Stream قاعدة البيانات
class TasksUpdatedInternalEvent extends TaskEvent {
  final List<TaskEntity> tasks;
  TasksUpdatedInternalEvent(this.tasks);
}

class TasksErrorInternalEvent extends TaskEvent {
  final String message;
  TasksErrorInternalEvent(this.message);
}