import '../../../../core/database/app_database.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Stream<List<TaskModel>> watchTasks();
  Future<List<TaskModel>> getTasks();
  Future<void> addTask(TaskModel task);
  Future<void> updateTask(int id, bool isCompleted);
  Future<void> deleteTask(int id);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final AppDatabase database;

  TaskLocalDataSourceImpl(this.database);

  @override
  Stream<List<TaskModel>> watchTasks() {
    return database.watchAllTasks().map(
          (rows) => rows.map(TaskModel.fromDrift).toList(),
    );
  }

  @override
  Future<List<TaskModel>> getTasks() async {
    final rows = await database.getAllTasks();
    return rows.map(TaskModel.fromDrift).toList();
  }

  @override
  Future<void> addTask(TaskModel task) async {
    await database.addTask(task.title);
  }

  @override
  Future<void> updateTask(int id, bool isCompleted) async {
    await database.updateTaskStatus(id, isCompleted);
  }

  @override
  Future<void> deleteTask(int id) async {
    await database.deleteTaskById(id);
  }
}