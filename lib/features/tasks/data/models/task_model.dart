import '../../../../core/database/app_database.dart';
import '../../domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {
  const TaskModel({
    super.id,
    required super.title,
    super.isCompleted = false,
  });

  // التحويل من صف Drift SQLite إلى TaskModel
  factory TaskModel.fromDrift(Task row) {
    return TaskModel(
      id: row.id,
      title: row.title,
      isCompleted: row.isCompleted,
    );
  }

  // التحويل من JSON (مفيد عند الربط المستقبلي بـ API أو Firebase)
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int?,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
    };
  }
}