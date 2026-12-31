import '../repositories/task_repository.dart';

class UpdateTask {
  final TaskRepository repository;

  UpdateTask(this.repository);

  Future<void> call(int id, bool isCompleted) async {
    await repository.updateTask(id, isCompleted);
  }
}