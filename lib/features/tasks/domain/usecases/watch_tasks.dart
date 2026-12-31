import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class WatchTasks {
  final TaskRepository repository;

  WatchTasks(this.repository);

  Stream<List<TaskEntity>> call() {
    return repository.watchTasks();
  }
}