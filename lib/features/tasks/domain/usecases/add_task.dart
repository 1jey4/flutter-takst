import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class AddTask {
  final TaskRepository repository;

  AddTask(this.repository);

  Future<void> call(TaskEntity task) async {
    if (task.title.trim().isEmpty) {
      throw Exception('لا يمكن ترك عنوان المهمة فارغاً');
    }
    await repository.addTask(
      TaskEntity(
        id: task.id,
        title: task.title.trim(),
        isCompleted: task.isCompleted,
      ),
    );
  }
}